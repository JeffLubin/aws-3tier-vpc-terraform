locals {
  name_prefix = "${var.project}-dev"

  common_tags = {
    Project   = var.project
    ManagedBy = "terraform"
  }
}
