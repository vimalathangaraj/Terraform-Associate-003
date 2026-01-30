locals {
    prefix = "${var.env}-vpc"
    enabled_subnets = {
        for k,v in var.subnets : k => v if v.enabled
    }
    enabled_firewalls = {
        for k,v in var.firewall_rules : k => v if v.enabled
    }


}