# Terraformulous

Infrastructure manager for personal projects. Terraformulous uses Terraform to manage the infrastructure behind them as code.

Currently managed:

- **Repositories**: the `terraformulous` GitHub repository and its settings (`stacks/github`)

Planned: Cloudflare DNS, a k3d cluster, ArgoCD and a Cloudflare Tunnel. See the [design doc](docs/superpowers/specs/2026-12-21-terraformulous-design.md).

## Layout

```
stacks/
  github/          GitHub repository settings (the only stack so far)
    tests/         terraform tests (mocked provider, no credentials needed)
.github/workflows/
  test.yml         fmt, validate and test on pull requests and pushes to main
```

Each stack is its own Terraform root with its own HCP Terraform workspace and state. Run Terraform commands from inside a stack, not the repo root.

## How deployment works

State is stored in HCP Terraform (organization `stourhoek`). Each stack gets its own workspace, and the workspace decides how it runs:

| Stack | Workspace | Execution | Trigger |
|---|---|---|---|
| `github` | `terraformulous-github` | Remote, VCS-driven | HCP watches `stacks/github/**` |
| future local stacks (cluster, platform) | `terraformulous-local` | Local, self-hosted runner | GitHub Action (not yet added) |

For `github`: open a pull request, `test.yml` runs the tests and HCP posts a speculative plan. After merging to `main`, HCP plans and waits for you to confirm the apply in its UI. Provider credentials (`GITHUB_TOKEN`) are sensitive environment variables on the HCP workspace, never in this repo.

The `cloud` block lives in `stacks/github/cloud.tf` and names the workspace only. The organization comes from the `TF_CLOUD_ORGANIZATION` environment variable.

## Requirements

- [Terraform](https://developer.hashicorp.com/terraform/install) 1.9 or later
- An HCP Terraform account with access to the `stourhoek` organization

## Local usage

```sh
terraform login                      # once, creates an HCP API token
cd stacks/github
export TF_CLOUD_ORGANIZATION=stourhoek
terraform init
```

Plans and applies for `github` run in HCP, not locally. A VCS-driven workspace rejects CLI-started applies.

## Tests

```sh
cd stacks/github
terraform init -backend=false   # see note below
terraform test
```

The tests use a mocked `github` provider, so they need no credentials or network. Note that `terraform init` contacts HCP whenever a `cloud` block exists, even with `-backend=false`. CI deletes `cloud.tf` from its own checkout first; locally, run `init` with `TF_CLOUD_ORGANIZATION` set and a valid login.

## Credentials

Never commit credentials. `*.tfvars` is git-ignored. Locally, export tokens as environment variables (for example `GITHUB_TOKEN`). In HCP, store them as sensitive workspace variables.
