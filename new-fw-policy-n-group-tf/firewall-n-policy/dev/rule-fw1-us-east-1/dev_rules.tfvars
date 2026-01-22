region                = "us-east-1"
application = "ntw"
env         = "dev" # Is being used for naming convention
environment = "Non-production::Dev" # For tagging purpose only
path_rule   = "rule-fw1-us-east-1"  # Path segment for rule files

# --- Firewall Policy Configuration ---
firewall_policy_name = "inspection-firewall-policy-dev"
domain_list_name   = "domain-allowlist-rg-dev"
five_tuple_rg_name = "five-tuple-rg-dev"
suricata_rg_name = "suricata-rg-dev"
stateful_rule_order  = "STRICT_ORDER"

# --- Capacities & Priorities ---
priority_domain_allowlist = 10 
priority_five_tuple       = 20
priority_suricata         = 30

enable_domain_allowlist = true
enable_5tuple_rules     = true
enable_suricata_rules   = true

domain_rg_capacity      = 1000
five_tuple_rg_capacity   = 1000 
suricata_rg_capacity     = 2000

# Define IP sets (rules variables)for Suricata rules
rule_ip_sets = {
  HOME_NET       = ["10.0.0.0/8"]
  S3_IP_RANGE   = ["52.216.0.0/15"]
  #INTERNAL_HOSTS = ["10.1.2.3/32"]
}