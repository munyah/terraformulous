# Plan-only tests using a mocked provider: no GitHub credentials or network needed.
mock_provider "github" {}

# Mock providers can't service the import block; override the imported
# resource so the plan uses its configured values instead.
override_resource {
  target = github_repository.terraformulous
  values = {}
}

run "repository_settings" {
  command = plan

  assert {
    condition     = github_repository.terraformulous.name == "terraformulous"
    error_message = "Repository name must be terraformulous."
  }

  assert {
    condition     = github_repository.terraformulous.visibility == "public"
    error_message = "Repository must be public."
  }

  assert {
    condition = (
      github_repository.terraformulous.has_issues &&
      !github_repository.terraformulous.has_discussions
    )
    error_message = "Issues must be enabled and discussions disabled."
  }

  assert {
    condition = (
      github_repository.terraformulous.allow_merge_commit &&
      github_repository.terraformulous.allow_squash_merge &&
      github_repository.terraformulous.allow_rebase_merge
    )
    error_message = "All merge strategies must be allowed."
  }

  assert {
    condition     = github_repository.terraformulous.archive_on_destroy
    error_message = "archive_on_destroy must be true so destroy archives rather than deletes."
  }
}

run "default_owner" {
  command = plan

  assert {
    condition     = var.github_owner == "munyah"
    error_message = "Default github_owner should be munyah."
  }
}

run "owner_override" {
  command = plan

  variables {
    github_owner = "some-org"
  }

  assert {
    condition     = var.github_owner == "some-org"
    error_message = "github_owner variable override was not applied."
  }
}
