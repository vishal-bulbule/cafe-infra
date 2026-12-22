# Where receipts are stored. Versioning lets us get back a deleted one.
resource "google_storage_bucket" "receipts" {
  name                        = "${var.project_id}-cafe-tf-receipts"
  location                    = var.region
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"

  versioning {
    enabled = true
  }
}

# Where our images live. Old ones are cleaned up by themselves.
resource "google_artifact_registry_repository" "images" {
  repository_id = "cafe-tf"
  location      = var.region
  format        = "DOCKER"

  cleanup_policies {
    id     = "keep-last-10"
    action = "KEEP"
    most_recent_versions {
      keep_count = 10
    }
  }

  cleanup_policies {
    id     = "delete-old"
    action = "DELETE"
    condition {
      older_than = "30d"
    }
  }
}# applied by the pipeline
