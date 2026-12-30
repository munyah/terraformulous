terraform {
  required_version = ">= 1.9.0"

  # State lives in HCP Terraform (local execution mode). The organization is
  # read from the TF_CLOUD_ORGANIZATION environment variable.
  cloud {
    workspaces {
      name = "terraformulous-github"
    }
  }

  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }
}
