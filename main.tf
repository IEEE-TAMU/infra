terraform {
  backend "s3" {
    bucket = "ieeetamu-infra"
    key    = "ieeetamu.org/terraform.tfstate"
    region = "auto"
    endpoints = {
      s3 = "https://0e6d466dd96fb5b35ed0748ee280321f.r2.cloudflarestorage.com"
    }
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
  }

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 4.0"
    }
  }
}

provider "cloudflare" {
  api_token = var.cloudflare_api_token
}
