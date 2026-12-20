terraform {

  required_version = ">= 1.17.3"

  required_providers {

    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }

    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.0"
    }

    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.0.0"
    }

    vercel = {
      source  = "vercel/vercel"
      version = "~> 4.0"
    }

    netlify = {
      source = "registry.terraform.io/netlify/netlify"
    }

    google = {
      source  = "hashicorp/google"
      version = "~> 8.2.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

provider "cloudflare" {}

provider "vercel" {}

provider "netlify" {}

provider "google" {}

provider "kubernetes" {}
