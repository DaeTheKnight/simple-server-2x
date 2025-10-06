resource "google_compute_instance" "this" {
  for_each     = var.subnets

  name         = "${var.server_name}-${each.key}"
  machine_type = var.machine_type
  zone         = "${each.value.region}-c"  # the "-c" part means you use the c zone in each region "${each.value.region}-a"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.this[each.key].id
    access_config {
        // Ephemeral public IP
        }
  }

  metadata_startup_script = file("shining-server.sh")
  tags                    = ["http-server"]
}
