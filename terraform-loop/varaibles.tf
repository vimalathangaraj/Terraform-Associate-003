variable "project_id" {
    type = string
    description = "GCP project ID"
}
variable "region"{
    type = string
    description = "GCP region"
}
variable "env" {
    type = string
}
variable "subnets" {
    type = map(object({
        cidr = string 
        public = bool
        enabled = bool
    }))
}
variable "firewall_rules" {
    type = map(object({
        protocol = string 
        ports = list (string)
        source_ranges = list (string)
        enabled = bool
    }))
}