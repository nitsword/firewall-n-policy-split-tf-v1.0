region                = "us-east-1"
transit_gateway_id    = "tgw-0c61971f6a5e960d9"
availability_zone_ids = ["use1-az1", "use1-az2", "use1-az4"]

application = "ntw"
env         = "dev" # Is being used for naming convention
environment = "Non-production::Dev" # For tagging purpose only

# --- Firewall Configuration ---
firewall_name = "inspection-firewall-dev"

#------- External Firewall Policy Configuration ------
firewall_policy_arn = "arn:aws:network-firewall:us-east-1:359416636780:firewall-policy/inspection-firewall-policy-dev"

# --- S3 Bucket Configuration ---
# --- S3 Bucket Name ---
bucket_name = "tmo-firewall-logs-bucket-test"

existing_s3_bucket_name = ""  # Leave empty to create a new bucket

# --- AWS iam role to grant access on s3 bucket---
s3_allowed_principals = [
  "arn:aws:iam::359416636780:user/terraform-test"
]