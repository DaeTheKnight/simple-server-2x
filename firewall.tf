resource "google_compute_firewall" "crystal_firewall" {
  depends_on = [resource.google_compute_network.
this]
  name    = var.firewall_name
  network = var.network

  direction     = "INGRESS"
  priority      = 1000

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags = ["http-server"]
}
