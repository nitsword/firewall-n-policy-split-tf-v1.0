resource "aws_networkfirewall_rule_group" "suricata_rule_group" {
  count    = var.enable_suricata_rules ? 1 : 0
  name     = "${var.application}-${var.env}-${var.suricata_rg_name}-${var.region}"
  capacity = var.suricata_rg_capacity
  type     = "STATEFUL"

  rule_group {
    rule_variables {
      dynamic ip_sets {
        for_each = var.ip_net_cidrs
        content {
          key = ip_sets.key

          ip_set {
            definition = ip_sets.value
          }
        }
      }
    }

    rules_source {
      rules_string = var.rules_string 
    }

    stateful_rule_options {
      rule_order = var.stateful_rule_order
    }
  }

  tags = merge({
    Name            = "${var.application}-${var.env}-suricata-rg-${var.region}"
    "Resource Type" = "suricata-rg"
  }, var.base_tags)
}