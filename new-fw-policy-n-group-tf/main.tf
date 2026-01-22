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


# Module for Suricata Rules
module "suricata_rules" {
  source                = "./modules/suricata_rules"
  environment           = var.environment
  application           = var.application
  region                = var.region
  env                   = var.env
  base_tags             = local.base_tags
  suricata_rg_name      = var.suricata_rg_name
  firewall_policy_name  = var.firewall_policy_name
  enable_suricata_rules = var.enable_suricata_rules
  stateful_rule_order   = var.stateful_rule_order
  ip_net_cidrs          = var.rule_ip_sets
  suricata_rg_capacity  = var.suricata_rg_capacity
  rules_string          = local.combined_suricata_rules
}

# Module for Domain List Rules
module "domain_rules" {
  source                    = "./modules/domain_list_rules"
  environment               = var.environment
  application               = var.application
  region                    = var.region
  env                       = var.env
  base_tags                 = local.base_tags
  domain_rg_name            = var.domain_list_name
  firewall_policy_name      = var.firewall_policy_name
  enable_domain_allowlist   = var.enable_domain_allowlist
  domain_rg_capacity        = var.domain_rg_capacity
  stateful_rule_order       = var.stateful_rule_order
  priority_domain_allowlist = var.priority_domain_allowlist
  domain_list               = local.allowed_domains
}

# Module for 5-Tuple Rules
module "five_tuple_rules" {
  source                 = "./modules/five_tuple_rules"
  environment            = var.environment
  application            = var.application
  region                 = var.region
  env                    = var.env
  base_tags              = local.base_tags
  five_tuple_rg_name     = var.five_tuple_rg_name
  firewall_policy_name   = var.firewall_policy_name
  five_tuple_rg_capacity = var.five_tuple_rg_capacity
  stateful_rule_order    = var.stateful_rule_order
  priority_five_tuple    = var.priority_five_tuple
  enable_5tuple_rules    = var.enable_5tuple_rules
  five_tuple_rules       = local.five_tuple_rules
}

# Firewall Policy Module
module "firewall_policy_conf" {
  source               = "./modules/firewall_policy_conf"
  environment          = var.environment
  application          = var.application
  region               = var.region
  env                  = var.env
  base_tags            = local.base_tags
  firewall_policy_name = var.firewall_policy_name
  stateful_rule_order  = var.stateful_rule_order

  domain_group_arn     = try(module.domain_rules.rule_group_arn, null)
  five_tuple_group_arn = module.five_tuple_rules.rule_group_arn
  suricata_group_arn   = try(module.suricata_rules.rule_group_arn, null)

  stateful_rule_group_arns    = var.stateful_rule_group_arns
  stateful_rule_group_objects = var.stateful_rule_group_objects
  priority_domain_allowlist   = var.priority_domain_allowlist
  priority_five_tuple         = var.priority_five_tuple
  priority_suricata           = var.priority_suricata
}

