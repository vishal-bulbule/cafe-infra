terraform {
  required_version = ">= 1.10"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 8.12"
    }
  }

  backend "gcs" {
    prefix = "cafe" # the bucket name comes from the pipeline
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}
