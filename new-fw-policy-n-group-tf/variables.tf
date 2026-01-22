variable "region" {
  description = "AWS region"
  type        = string
}

variable "firewall_policy_name" {
  description = "Name of the firewall policy"
  type        = string
  default     = "inspection-firewall-policy"
}

variable "priority_domain_allowlist" {
  description = "Priority for the Domain ALLOWLIST rule group (STRICT_ORDER evaluation)."
  type        = number
}

variable "priority_five_tuple" {
  description = "Priority for the 5-Tuple rule group (STRICT_ORDER evaluation)."
  type        = number
}

variable "stateful_rule_group_arns" {
  description = "List of ARNs for stateful rule groups"
  type        = list(string)
  default     = []
}

variable "five_tuple_rg_capacity" {
  description = "Capacity for the 5-Tuple rule group."
  type        = number
}


variable "domain_rg_capacity" {
  description = "Capacity for the Domain rule group."
  type        = number
}

variable "allowed_domains_list" {
  description = "FQDNs/domains for targets in the Domain List rule group."
  type        = list(string)
  default     = []
}

variable "enable_domain_allowlist" {
  type    = bool
  default = false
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
  default = { "Created by" = "Cloud Network Team" }
}

variable "stateful_rule_order" {
  description = "Stateful rule evaluation order for Network Firewall: 'STRICT_ORDER' or 'DEFAULT_ORDER'."
  type        = string
  default     = "STRICT_ORDER"
  validation {
    condition     = contains(["STRICT_ORDER", "DEFAULT_ORDER"], var.stateful_rule_order)
    error_message = "stateful_rule_order must be either STRICT_ORDER or DEFAULT_ORDER"
  }
}

variable "stateful_rule_group_objects" {
  description = "List of objects with ARN and priority for external stateful rule groups"
  type        = list(object({ arn = string, priority = number }))
  default     = []
}

variable "suricata_rg_capacity" {
  description = "Capacity for the suricata stateful rule group."
  type        = number
}

variable "priority_suricata" {
  type        = number
  description = "The priority for the Suricata rule group (e.g., 10)"
}

variable "suricata_group_arn" {
  type    = string
  default = null
}

variable "enable_suricata_rules" {
  description = "Boolean to enable or disable the Suricata rule group"
  type        = bool
  default     = true
}

variable "enable_5tuple_rules" {
  description = "Boolean to enable or disable the 5-tuple rule group"
  type        = bool
  default     = true
}

variable "rule_ip_sets" {
  description = "A map of IP set variables for Suricata rules"
  type        = map(list(string))
  default     = null
}

variable "five_tuple_rg_name" {
  description = "The exact name of the 5-Tuple rule group in AWS."
  type        = string
}
variable "domain_list_name" {
  description = "The exact name of the Domain Allowlist rule group in AWS."
  type        = string
}

variable "suricata_rg_name" {
  description = "The exact name of the Suricata rule group in AWS."
  type        = string
}

variable "path_rule" {
  description = "Path to the rule configuration directory"
  type        = string
}