output "firewall_policy_arn" {
  description = "The ARN of the Firewall Policy."
  value       = module.firewall_policy_conf.firewall_policy_arn
}

output "domain_rule_group_arn" {
  description = "ARN of the domain list rule group."
  value       = module.domain_rules.rule_group_arn
}

output "five_tuple_rule_group_arn" {
  description = "ARN of the 5-tuple rule group."
  value       = module.five_tuple_rules.rule_group_arn
}

output "suricata_rule_group_arn" {
  description = "ARN of the Suricata rule group."
  value       = module.suricata_rules.rule_group_arn
}

