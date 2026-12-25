terraform {
  backend "gcs" {
    bucket = "mage-os-tf-state"
    prefix = "terraform/state"
  }

  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.2"
    }
  }
}

provider "github" {
  owner = var.organization_name
  app_auth {
    id              = var.github_app_id
    installation_id = var.github_app_installation_id
    pem_file        = var.github_app_pem_file
  }
}

data "github_user" "mage-os-ci" {
  username = "mage-os-ci"
}

data "github_user" "users" {
  for_each = toset(distinct(flatten([
    for repo in var.repositories : try(repo.users, [])
  ])))
  username = each.key
}

# Using exclusively github_team_membership properly sends invitation, but
# doesn't handle revoking organization membership. Someone can be a part of
# organization, but not belong to any team. Stating membership explicitly also
# makes transitions between administrators and normal members possible in
# single apply.
resource "github_membership" "users" {
  for_each = toset(distinct(concat(
    flatten([for team in var.teams : team.members]),
    var.administrators,
  )))
  username = each.key
  role     = contains(var.administrators, each.key) ? "admin" : "member"
}

resource "github_team" "teams" {
  for_each    = var.teams
  name        = each.key
  description = each.value.description
  privacy     = "closed"
}

resource "github_team_membership" "members" {
  for_each = { for i in flatten([
    for team_name, team in var.teams : [
      for member in team.members : {
        team = team_name
        user = member
      }
    ]
  ]) : "${i.user}_${i.team}" => i }
  team_id  = github_team.teams[each.value.team].id
  username = each.value.user
  # Administrators are automatically assigned maintainer role. Do it explicitly
  # to avoid state discrepancy.
  role = contains(
    var.administrators, each.value.user
  ) ? "maintainer" : "member"
}

resource "github_repository" "mirrors" {
  for_each     = var.mirror_repositories
  name         = each.key
  description  = each.value.description
  has_issues   = false
  has_projects = false
  has_wiki     = false
  topics       = try(each.value.topics, [])

  lifecycle {
    # Never try to replace repository in order to change its configuration.
    prevent_destroy = true
  }
}

resource "github_branch_protection" "mirrors" {
  for_each       = var.mirror_repositories
  repository_id  = github_repository.mirrors[each.key].node_id
  pattern        = "*"
  enforce_admins = true
  restrict_pushes {
    blocks_creations = false
    push_allowances  = [data.github_user.mage-os-ci.node_id]
  }
  allows_force_pushes = true
}

resource "github_repository" "repositories" {
  for_each               = var.repositories
  name                   = each.key
  description            = each.value.description
  has_issues             = true
  has_projects           = true
  has_wiki               = false
  topics                 = try(each.value.topics, [])
  auto_init              = true
  delete_branch_on_merge = true
  homepage_url           = try(each.value.homepage_url, "")
  archived               = try(each.value.archived, false)
  visibility             = try(each.value.visibility, null)

  lifecycle {
    # Never try to replace repository in order to change its configuration.
    prevent_destroy = true
    # The GitHub App lacks Pages permission; without this, repos with Pages enabled fail with 403 on apply.
    ignore_changes = [pages]
  }
}

resource "github_branch_protection" "repositories-release-please" {
  for_each      = { for key, value in var.repositories : key => value if try(value.release_please_branch, "") != "" && try(value.visibility, "public") != "private" }
  repository_id = github_repository.repositories[each.key].node_id
  pattern       = each.value.release_please_branch
  restrict_pushes {
    blocks_creations = false
    push_allowances = concat(
      [data.github_user.mage-os-ci.node_id],
      var.release_app_node_id == null ? [] : [var.release_app_node_id],
    )
  }
  force_push_bypassers = [data.github_user.mage-os-ci.node_id]
}

# Release environment for repositories that use release-please. The release
# app's private key lives here instead of in an organization secret, so only
# workflows running on the default branch can read it. A named branch policy is required:
# every branch matches the "*" protection rule, so "protected branches only"
# would let any branch use the environment.
locals {
  release_repositories = nonsensitive(var.release_app_pem == null) ? {} : {
    for key, value in var.repositories : key => value
    if try(value.release_please_branch, "") != "" && try(value.archived, false) == false
  }
}

resource "github_repository_environment" "release" {
  for_each    = local.release_repositories
  repository  = github_repository.repositories[each.key].name
  environment = "release"
  deployment_branch_policy {
    protected_branches     = false
    custom_branch_policies = true
  }
}

resource "github_repository_environment_deployment_policy" "release-main" {
  for_each       = local.release_repositories
  repository     = github_repository.repositories[each.key].name
  environment    = github_repository_environment.release[each.key].environment
  branch_pattern = try(each.value.default_branch, "main")
}

resource "github_actions_environment_secret" "release-app-private-key" {
  for_each        = local.release_repositories
  repository      = github_repository.repositories[each.key].name
  environment     = github_repository_environment.release[each.key].environment
  secret_name     = "BOT_APP_PRIVATE_KEY"
  plaintext_value = var.release_app_pem
}

resource "github_branch_protection" "repositories" {
  for_each      = { for key, value in var.repositories : key => value if try(value.archived, false) == false && try(value.visibility, "public") != "private" }
  repository_id = github_repository.repositories[each.key].node_id
  pattern       = "*"

  required_status_checks {
    strict   = true
    contexts = []
  }

  required_pull_request_reviews {
    require_code_owner_reviews      = true
    required_approving_review_count = 1
    dismiss_stale_reviews           = true
    restrict_dismissals             = true
    dismissal_restrictions = [
      github_team.teams["tech-lead"].node_id,
    ]
  }

  restrict_pushes {
    push_allowances = try(each.value.is_part_of_monorepo, false) ? [data.github_user.mage-os-ci.node_id] : concat(
      [for team in each.value.teams : github_team.teams[team].node_id],
      [for user in try(each.value.users, []) : data.github_user.users[user].node_id]
    )
  }
}

# The dashboard workflow pushes snapshots to `data` with GITHUB_TOKEN, which can't be a push allowance.
# An exact branch name takes precedence over the "*" rule above.
resource "github_branch_protection" "dashboard-data" {
  repository_id = github_repository.repositories["dashboard"].node_id
  pattern       = "data"
}

resource "github_branch_default" "repositories" {
  for_each   = { for key, value in var.repositories : key => value if try(value.default_branch, "") != "" }
  repository = github_repository.repositories[each.key].name
  branch     = each.value.default_branch
}

resource "github_team_repository" "teams" {
  for_each = { for i in flatten([
    for repository_name, repository in var.repositories : [
      for team in try(repository.teams, []) : {
        repository = repository_name
        team       = team
      }
    ]
  ]) : "${i.repository}_${i.team}" => i }
  team_id    = github_team.teams[each.value.team].name
  repository = github_repository.repositories[each.value.repository].name
  permission = "push"
}

# Direct admin access for individual users, from a repository's `admins` list.
# EXCEPTION, NOT A DEFAULT: admin bypasses the classic branch protection, so the
# holder can merge without code-owner review. Only grant it when the repo has no
# other active reviewer. Never grant it on distribution or infrastructure repos
# (release, CI, mirrors, this repo). Say in the PR why it's needed.
resource "github_repository_collaborator" "admins" {
  for_each = { for i in flatten([
    for repository_name, repository in var.repositories : [
      for user in try(repository.admins, []) : {
        repository = repository_name
        user       = user
      }
    ]
  ]) : "${i.repository}_${i.user}" => i }
  repository = github_repository.repositories[each.value.repository].name
  username   = each.value.user
  permission = "admin"
}

resource "github_team_repository" "tech-lead" {
  for_each   = var.repositories
  team_id    = github_team.teams["tech-lead"].id
  repository = github_repository.repositories[each.key].name
  permission = "maintain"
}

resource "github_repository_file" "codeowners" {
  for_each   = var.repositories
  repository = github_repository.repositories[each.key].name
  branch     = github_repository.repositories[each.key].default_branch
  file       = "CODEOWNERS"
  content = "* ${join(
    " ",
    concat(
      formatlist("@${var.organization_name}/%s", try(each.value.teams, [])),
      formatlist("@%s", try(each.value.users, []))
    )
  )}"
  commit_message      = "Managed by Terraform"
  commit_author       = "mage-os-ci"
  commit_email        = "info@mage-os.org"
  overwrite_on_create = true

  lifecycle {
    ignore_changes = [
      commit_author,
      commit_email,
    ]
  }
}

resource "github_repository_file" "merge-upstream-changes" {
  for_each = {
    for key, value in var.repositories : key => value
    if startswith(key, "mageos-") && contains(keys(github_repository.mirrors), replace(key, "mageos-", "mirror-"))
  }
  repository          = github_repository.repositories[each.key].name
  branch              = github_repository.repositories[each.key].default_branch
  file                = ".github/workflows/merge-upstream-changes.yml"
  content             = <<-EOT
on:
  schedule:
    - cron: "10 10 * * *" # This gives mirror sync, which runs at 9:57, some time to complete.
  workflow_dispatch: {}
permissions:
  contents: write
  pull-requests: write
jobs:
  merge-from-mirror:
    uses: mage-os/infrastructure/.github/workflows/merge-upstream-changes.yml@main
    with:
      upstream: ${github_repository.mirrors[replace(each.key, "mageos-", "mirror-")].http_clone_url}
      matrix: '{ branch: ["${github_repository.mirrors[replace(each.key, "mageos-", "mirror-")].default_branch}"] }'
    secrets:
      DISCORD_WEBHOOK: $${{ secrets.DISCORD_WEBHOOK }}
      MAGEOS_GITHUB_TOKEN: $${{ secrets.MAGE_OS_CI_TOKEN }}
EOT
  commit_message      = "Managed by Terraform"
  commit_author       = "mage-os-ci"
  commit_email        = "info@mage-os.org"
  overwrite_on_create = true

  lifecycle {
    ignore_changes = [
      commit_author,
      commit_email,
    ]
  }
}

resource "github_repository_file" "sansec_ecomscan_workflow" {
  for_each = {
    for k, v in var.repositories : k => v
    if !github_repository.repositories[k].archived
  }
  repository          = github_repository.repositories[each.key].name
  branch              = github_repository.repositories[each.key].default_branch
  file                = ".github/workflows/sansec-ecomscan.yml"
  content             = <<-EOT
name: Sansec eComscan Security Scan

on:
  push:
  pull_request_target:
  workflow_dispatch:

concurrency:
  group: $${{ github.workflow }}-$${{ github.event.pull_request.number || github.ref }}
  cancel-in-progress: $${{ github.event_name == 'pull_request_target' }}

jobs:
  run-ecomscan:
    name: Run Sansec eComscan
    runs-on: ubuntu-latest
    timeout-minutes: 10
    permissions:
      contents: read

    steps:
      - name: Download eComscan
        run: |
          mkdir -p "$RUNNER_TEMP/scanner"
          wget -O "$RUNNER_TEMP/scanner/ecomscan" https://ecomscan.com/downloads/linux-amd64/ecomscan
          chmod +x "$RUNNER_TEMP/scanner/ecomscan"

      - name: Checkout repository
        uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7.0.1
        with:
          ref: $${{ github.event.pull_request.head.sha }}
          path: source
          allow-unsafe-pr-checkout: true
          persist-credentials: false

      - name: Remove symlinks
        run: find source -type l -delete

      - name: Run eComscan
        env:
          ECOMSCAN_KEY: $${{ secrets.SANSEC_LICENSE_KEY }}
          ECOMSCAN_SKIP_SERVER_CHECKS: 1
        run: |
          if [ -z "$ECOMSCAN_KEY" ]; then
            echo "::error::SANSEC_LICENSE_KEY is not available to this run"
            exit 1
          fi
          token=$(openssl rand -hex 16)
          echo "::stop-commands::$token"
          output=$("$RUNNER_TEMP/scanner/ecomscan" --no-auto-update --skip-database --deep --format=csv source)
          if [ -n "$output" ]; then
            echo "Security issues found:"
            echo "$output"
          fi
          echo "::$token::"
          if [ -n "$output" ]; then
            exit 1
          fi
EOT
  commit_message      = "Add Sansec eComscan workflow"
  commit_author       = "mage-os-ci"
  commit_email        = "info@mage-os.org"
  overwrite_on_create = true

  lifecycle {
    ignore_changes = [
      commit_author,
      commit_email,
    ]
  }
}
