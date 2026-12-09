mock_provider "github" {}

run "users_get_push" {
  command = plan

  assert {
    condition     = toset([for u in github_repository_collaborators.repositories["module-pagebuilder-template-import-export"].user : u.username]) == toset(["dadolun95", "SamueleMartini", "lucafuser"])
    error_message = "Every repo `users` entry must become a direct collaborator."
  }

  assert {
    condition     = alltrue([for u in github_repository_collaborators.repositories["module-pagebuilder-template-import-export"].user : u.permission == "push"])
    error_message = "`users` get push, never maintain or admin (admin comes only from `admins`)."
  }
}

run "repos_without_users_have_no_direct_collaborators" {
  command = plan

  assert {
    condition     = length(github_repository_collaborators.repositories["mageos-magento2"].user) == 0
    error_message = "Repos without `users` must have no direct collaborators (authoritative)."
  }
}

run "teams_left_to_team_repository" {
  command = plan

  assert {
    condition     = length(github_repository_collaborators.repositories["mageos-magento2"].team) == 0
    error_message = "Team access stays managed by github_team_repository."
  }

  assert {
    condition     = length(github_repository_collaborators.repositories["mageos-magento2"].ignore_team) == length(var.teams)
    error_message = "Every Terraform-managed team must be ignored so team grants are not removed."
  }
}

run "archived_repos_excluded" {
  command = plan

  assert {
    condition = alltrue([
      for repo in ["mage-os-website", "magento-gitpod"] : !contains(keys(github_repository_collaborators.repositories), repo)
    ])
    error_message = "Archived repos are read-only and must not be managed."
  }
}

run "admins_get_admin" {
  command = plan

  assert {
    condition = alltrue([
      for repo in ["devdocs", "devdocs-website"] : contains(
        [for u in github_repository_collaborators.repositories[repo].user : "${u.username}:${u.permission}"],
        "DavidLambauer:admin"
      )
    ])
    error_message = "Every repo `admins` entry must become a direct collaborator with admin."
  }
}

run "admin_wins_over_user" {
  command = plan

  variables {
    repositories = {
      both = {
        description = "test"
        teams       = ["distribution"]
        users       = ["alice", "bob"]
        admins      = ["alice"]
      }
    }
  }

  assert {
    condition = toset([for u in github_repository_collaborators.repositories["both"].user : "${u.username}:${u.permission}"]) == toset(["alice:admin", "bob:push"])
    error_message = "A user in both `users` and `admins` must appear once, with admin."
  }
}
