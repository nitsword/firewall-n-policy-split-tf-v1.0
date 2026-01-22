locals {
  # Construct the base_tags map dynamically
  base_tags = {
    "Environment" = var.env
    "Application" = var.application
    "Region"      = var.region
    "Created by"  = "Cloud Network Team"
  }
}