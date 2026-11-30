resource "docker_network" "private_vpc" {
  name   = "${var.project_prefix}-vpc"
  driver = "bridge"

  ipam_config {
    subnet  = var.subnet_cidr
    gateway = "10.10.1.1"
  }
}
