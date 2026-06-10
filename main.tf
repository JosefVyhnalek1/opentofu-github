terraform {
  backend "local" {
    path = "terraform.tfstate"
  }
  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }
}

provider "github" {
  owner = "JosefVyhnalek1"
  token = var.github_token
}

variable "github_token" {
  type      = string
  sensitive = true
}

resource "github_repository" "test-repo-1" {
  name        = "test-repo-1"
  description = "Test repo 1"
  visibility  = "public"
  auto_init   = true
}

resource "github_repository" "test-repo-2" {
  name        = "test-repo-2"
  description = "Test repo 2"
  visibility  = "public"
  auto_init   = true
}

resource "github_repository_ruleset" "ruleset_one" {
  name        = "Test Ruleset"
  repository  = "test-repo-1"
  target      = "branch"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["~DEFAULT_BRANCH"]
      exclude = []
    }
  }

  rules {
    deletion = true
  }
}