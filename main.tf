resource "google_compute_router" "default" {
  name    = "${var.project}-${var.env}"
  region  = var.region
  project = var.project_id
  network = var.network
}

resource "google_compute_router_nat" "default" {
  name                               = "${var.project}-${var.env}"
  project                            = var.project_id
  router                             = google_compute_router.default.name
  region                             = var.region
  nat_ip_allocate_option             = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"
}