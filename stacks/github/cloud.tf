# State lives in HCP Terraform (VCS-driven workspace). The organization is
# read from the TF_CLOUD_ORGANIZATION environment variable.
#
# Kept in its own file so CI can delete it: `terraform init` contacts HCP
# whenever a cloud block exists, and CI has no HCP credentials.
terraform {
  cloud {
    workspaces {
      name = "terraformulous-github"
    }
  }
}
