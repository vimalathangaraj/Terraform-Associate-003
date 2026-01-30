resource "google_compute_network" "vpc" {
    name = local.prefix
    auto_create_subnetworks = false

}
resource "google_compute_subnetwork" "subnet"{
    for_each = local.enabled_subnets
    name = "${local.prefix}-${each.key}"
    ip_cidr_range = each.value.cidr
    region = var.region
    network = google_compute_network.vpc.id
    private_ip_google_access = !each.value.public
}
resource "google_compute_firewall" "fw-rules" {
    for_each = local.enabled_firewalls
    name = "${local.prefix}-${each.key}"
    network = google_compute_network.vpc.id

    allow {
        protocol = each.value.protocol
        ports = each.value.ports
    }
    source_ranges = each.value.source_ranges
    
    
    

}