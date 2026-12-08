mock_provider "github" {}

# github_team ids are numeric in real state; the mock would generate a random string.
override_resource {
  target = github_team.teams["tech-lead"]
  values = {
    id = "4242"
  }
}

variables {
  github_app_id = "123456"
}

run "default_branch_not_main_is_protected" {
  command = plan

  assert {
    condition     = contains(github_repository_ruleset.repositories["module-page-builder-widget"].conditions[0].ref_name[0].include, "~DEFAULT_BRANCH")
    error_message = "module-page-builder-widget (default branch master) must protect ~DEFAULT_BRANCH."
  }
}

run "private_repo_excluded" {
  command = plan

  assert {
    condition     = !contains(keys(github_repository_ruleset.repositories), "mage-os-org-dns")
    error_message = "Private repo mage-os-org-dns must not get a ruleset."
  }
}

run "archived_excluded" {
  command = plan

  assert {
    condition = alltrue([
      for repo in ["mage-os-website", "magento-gitpod"] : !contains(keys(github_repository_ruleset.repositories), repo)
    ])
    error_message = "Archived repos must not get a ruleset."
  }
}

run "monorepo_excluded" {
  command = plan

  assert {
    condition = alltrue([
      for repo in ["mageos-async-events-aws", "mageos-async-events-azure", "mageos-async-events-gcp"] : !contains(keys(github_repository_ruleset.repositories), repo)
    ])
    error_message = "Monorepo sub-packages must not get a ruleset."
  }
}

run "magento2_patterns" {
  command = plan

  assert {
    condition     = github_repository_ruleset.repositories["mageos-magento2"].conditions[0].ref_name[0].include == tolist(["~DEFAULT_BRANCH", "refs/heads/*-develop", "refs/heads/release/*"])
    error_message = "mageos-magento2 must protect the default branch, *-develop and release/*."
  }
}

run "long_lived_branch_patterns" {
  command = plan

  assert {
    condition = alltrue([
      for repo, pattern in {
        "mageos-inventory"                  = "refs/heads/develop"
        "mageos-magento-zend-cache"         = "refs/heads/main"
        "mageos-magento-zf-db"              = "refs/heads/*.x"
        "mageos-async-events"               = "refs/heads/*.x"
        "mageos-magento-composer-installer" = "refs/heads/master"
        "module-seo"                        = "refs/heads/release/*"
        "mageos-magento2-sample-data"       = "refs/heads/*-develop"
      } : contains(github_repository_ruleset.repositories[repo].conditions[0].ref_name[0].include, pattern)
    ])
    error_message = "Long-lived non-default branches from the branch inventory must stay protected."
  }
}

run "rules_and_bypass" {
  command = plan

  assert {
    condition     = github_repository_ruleset.repositories["mageos-magento2"].rules[0].deletion == true
    error_message = "Protected branches must not be deletable."
  }

  assert {
    condition     = github_repository_ruleset.repositories["mageos-magento2"].rules[0].non_fast_forward == true
    error_message = "Protected branches must block force pushes."
  }

  assert {
    condition     = github_repository_ruleset.repositories["mageos-magento2"].rules[0].pull_request[0].required_approving_review_count == 1
    error_message = "One approving review must be required."
  }

  assert {
    condition     = github_repository_ruleset.repositories["mageos-magento2"].rules[0].pull_request[0].require_code_owner_review == true
    error_message = "Code owner review must be required."
  }

  assert {
    condition     = github_repository_ruleset.repositories["mageos-magento2"].rules[0].pull_request[0].dismiss_stale_reviews_on_push == true
    error_message = "Stale reviews must be dismissed on push."
  }

  assert {
    condition     = length(github_repository_ruleset.repositories["mageos-magento2"].bypass_actors) == 3
    error_message = "Exactly three bypass actors expected."
  }

  assert {
    condition     = github_repository_ruleset.repositories["mageos-magento2"].bypass_actors[0].actor_type == "OrganizationAdmin"
    error_message = "First bypass actor must be OrganizationAdmin."
  }

  assert {
    condition     = github_repository_ruleset.repositories["mageos-magento2"].bypass_actors[0].actor_id == 1
    error_message = "OrganizationAdmin bypass actor_id must be 1."
  }

  assert {
    condition     = github_repository_ruleset.repositories["mageos-magento2"].bypass_actors[1].actor_type == "Integration"
    error_message = "Second bypass actor must be the Terraform GitHub App (Integration)."
  }

  assert {
    condition     = github_repository_ruleset.repositories["mageos-magento2"].bypass_actors[1].actor_id == 123456
    error_message = "Integration bypass actor_id must be var.github_app_id."
  }

  assert {
    condition     = alltrue([for actor in slice(github_repository_ruleset.repositories["mageos-magento2"].bypass_actors, 0, 2) : actor.bypass_mode == "always"])
    error_message = "Org admins and the Terraform App must use bypass_mode = always."
  }

  assert {
    condition     = github_repository_ruleset.repositories["mageos-magento2"].bypass_actors[2].actor_type == "Team"
    error_message = "Third bypass actor must be the tech-lead team."
  }

  assert {
    condition     = github_repository_ruleset.repositories["mageos-magento2"].bypass_actors[2].bypass_mode == "pull_request"
    error_message = "tech-lead may only bypass when merging a pull request, never on direct pushes."
  }

  assert {
    condition     = github_repository_ruleset.repositories["mageos-magento2"].bypass_actors[2].actor_id == 4242
    error_message = "Team bypass actor must be the tech-lead team."
  }
}

run "classic_rule_unchanged_in_pr1" {
  command = plan

  assert {
    condition     = contains(keys(github_branch_protection.repositories), "mageos-magento2")
    error_message = "PR 1 must keep the classic * rule so there is no gap in protection."
  }
}
