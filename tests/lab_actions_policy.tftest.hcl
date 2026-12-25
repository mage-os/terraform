mock_provider "github" {}

mock_provider "github" {
  alias = "lab"
}

variables {
  # OpenTofu 1.13 cannot import resources with a mock provider (opentofu/opentofu#4776).
  import_actions_policy = false
}

run "lab_organization_is_left_alone_without_its_installation" {
  command = plan

  assert {
    condition     = length(github_actions_organization_permissions.lab) == 0
    error_message = "Without the lab installation id, the lab organization must not be managed."
  }
}

run "lab_organization_is_left_alone_with_an_empty_installation" {
  command = plan

  variables {
    # What TF_VAR_github_app_lab_installation_id is while the secret does not exist.
    github_app_lab_installation_id = ""
  }

  assert {
    condition     = length(github_actions_organization_permissions.lab) == 0
    error_message = "An empty lab installation id must not manage the lab organization."
  }
}

run "lab_allows_everything_mage_os_allows_and_its_own" {
  command = plan

  variables {
    github_app_lab_installation_id = "1"
  }

  assert {
    condition = alltrue([
      for pattern in concat(var.allowed_actions, var.lab_allowed_actions) :
      contains(github_actions_organization_permissions.lab[0].allowed_actions_config[0].patterns_allowed, pattern)
    ])
    error_message = "The lab organization must allow every Mage-OS action and every lab-only action."
  }
}
