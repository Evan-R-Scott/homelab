terraform {
  required_version = ">= 1.13"

  required_providers {
    multipass = {
      source  = "larstobi/multipass"
      version = "~> 1.4"
    }

    tailscale = {
      source  = "tailscale/tailscale"
      version = "~> 0.30"
    }

    local = {
      source  = "hashicorp/local"
      version = "~> 2.9"
    }
  }
}

provider "multipass" {}
provider "tailscale" {}