# Adopt the existing repository. The import block makes the first plan
# attach this resource to the live repo instead of creating a new one.
import {
  to = github_repository.terraformulous
  id = "terraformulous"
}

# Keep these settings in line with the live repo so the first plan shows
# no changes. Adjust after reviewing `terraform plan`.
resource "github_repository" "terraformulous" {
  name        = "terraformulous"
  description = "Infrastructure repo for personal projects"
  visibility  = "public"

  has_issues      = true
  has_projects    = true
  has_wiki        = true
  has_discussions = false

  allow_merge_commit     = true
  allow_squash_merge     = true
  allow_rebase_merge     = true
  delete_branch_on_merge = false

  archive_on_destroy = true

  lifecycle {
    prevent_destroy = true
  }
}
