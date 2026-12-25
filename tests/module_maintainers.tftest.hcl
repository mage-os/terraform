mock_provider "github" {}

mock_provider "github" {
  alias = "lab"
}

variables {
  # OpenTofu 1.13 cannot import resources with a mock provider (opentofu/opentofu#4776).
  import_actions_policy = false
}

run "module_maintainers_team_exists" {
  command = plan

  assert {
    condition     = contains(keys(github_team.teams), "module-maintainers")
    error_message = "The module-maintainers team must exist."
  }
}

run "every_lab_module_grants_module_maintainers_push" {
  command = plan

  assert {
    condition = alltrue([
      for repo, value in var.repositories : contains(keys(github_team_repository.teams), "${repo}_module-maintainers")
      if contains(try(value.topics, []), "mage-os-lab") && !try(value.archived, false)
    ])
    error_message = "Every non-archived repo tagged mage-os-lab must give module-maintainers push access."
  }
}

run "module_maintainers_only_on_lab_modules" {
  command = plan

  assert {
    condition = alltrue([
      for key, binding in github_team_repository.teams : contains(try(var.repositories[binding.repository].topics, []), "mage-os-lab")
      if binding.team_id == "module-maintainers"
    ])
    error_message = "module-maintainers must only be granted on repos tagged mage-os-lab."
  }
}

run "module_maintainers_are_code_owners" {
  command = plan

  assert {
    condition     = strcontains(github_repository_file.codeowners["module-seo"].content, "@Mage-OS/module-maintainers")
    error_message = "module-maintainers must be listed in lab module CODEOWNERS."
  }
}
