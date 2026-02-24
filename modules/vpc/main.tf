resource "google_compute_network" "this_vpc" {
  name                    = var.network_name
  auto_create_subnetworks = false

}

resource "google_compute_subnetwork" "this_subnets" {
  for_each      = var.subnets
  name          = each.key
  ip_cidr_range = each.value.cidr
  region        = each.value.region
  network       = google_compute_network.this_vpc.name
}
