variable "firewall_policy_name" {
  description = "Name for the AWS Network Firewall policy."
  type        = string
}

variable "suricata_rg_capacity" {
  description = "Capacity for the suricata stateful rule group."
  type        = number
}

variable "ip_net_cidrs" {
  description = "CIDR blocks for the home network."
  type        = map(list(string))
  default     = {}
}

variable "enable_suricata_rules" {
  type    = bool
  default = false
}

variable "tags" {
  description = "Tags to apply to the VPC"
  type        = map(string)
  default     = {}
}

variable "rules_string" {
  description = "The concatenated Suricata rules string."
  type        = string
  default = ""
}

variable "stateful_rule_order" {
  description = "The order in which stateful rules are evaluated."
  type        = string
  default     = "STRICT_ORDER"
}

variable "suricata_rg_name" {
  description = "Name for the Suricata rule group."
  type        = string
  default     = ""
}

variable "application" { type = string }
variable "environment" { type = string }
variable "region" { type = string }
variable "base_tags" { type = map(string) }
variable "env" { type = string }