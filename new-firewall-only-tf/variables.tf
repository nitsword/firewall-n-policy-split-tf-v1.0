variable "region" {
  description = "AWS region"
  type        = string
}

variable "azs" {
  description = "List of availability zones"
  type        = list(string)
  default     = []
}

variable "bucket_name" {
  description = "Name of the s3 bucket"
  type        = string
  default     = ""
}

variable "firewall_name" {
  description = "Name of the firewall"
  type        = string
  default     = "inspection-firewall"
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to resources"
  default     = {}
}

variable "application" { type = string }
variable "environment" { type = string }
variable "env" { type = string }

variable "base_tags" {
  type    = map(string)
  default = {}
}

variable "transit_gateway_id" {
  description = "Transit Gateway ID"
  type        = string
}

variable "availability_zone_ids" {
  type        = list(string)
  description = "List of physical AZ IDs (e.g., use1-az1, use1-az2)"
}

variable "existing_s3_bucket_name" {
  description = "Name of an existing S3 bucket. If left empty, a new bucket will be created."
  type        = string
  default     = ""
}

variable "s3_allowed_principals" {
  description = "List of IAM ARNs allowed to access the S3 bucket"
  type        = list(string)
}

variable "firewall_policy_arn" {
  description = "ARN of the Network Firewall Policy"
  type        = string
}