terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.5"
    }
  }
}


provider "aws" {
  region = var.region
}

# Configure Firewall module
module "firewall" {
  source                = "./modules/firewall"
  application           = var.application
  environment           = var.environment
  region                = var.region
  env                   = var.env
  base_tags             = local.base_tags
  firewall_name         = var.firewall_name
  firewall_policy_arn   = var.firewall_policy_arn
  transit_gateway_id    = var.transit_gateway_id
  availability_zone_ids = var.availability_zone_ids
  depends_on = [
    module.secure_s3_bucket
  ]
}

# Configure S3 bucket module
module "secure_s3_bucket" {
  source                  = "./modules/s3_bucket"
  application             = var.application
  environment             = var.environment
  env                     = var.env
  base_tags               = local.base_tags
  bucket_name_segment     = var.bucket_name
  existing_s3_bucket_name = var.existing_s3_bucket_name
  allowed_principal_arns  = var.s3_allowed_principals
}

# Configure Logging for firewall
resource "aws_networkfirewall_logging_configuration" "this" {
  firewall_arn = module.firewall.firewall_arn

  logging_configuration {
    #Alert Logs (Traffic matching DROP, ALERT, or REJECT rules)
    log_destination_config {
      log_destination = {
        bucketName = module.secure_s3_bucket.bucket_id
        prefix     = "alerts"
      }
      log_destination_type = "S3"
      log_type             = "ALERT"
    }
    #  TLS Logs (Encryption Handshake Events)
    log_destination_config {
      log_destination = {
        bucketName = module.secure_s3_bucket.bucket_id
        prefix     = "tls"
      }
      log_destination_type = "S3"
      log_type             = "TLS"
    }
    # Flow Logs (Standard network traffic metadata)
    log_destination_config {
      log_destination = {
        bucketName = module.secure_s3_bucket.bucket_id
        prefix     = "flow"
      }
      log_destination_type = "S3"
      log_type             = "FLOW"
    }
  }
}

