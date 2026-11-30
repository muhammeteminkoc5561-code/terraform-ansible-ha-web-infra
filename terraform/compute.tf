resource "docker_image" "ubuntu_node" {
  name         = "ubuntu:24.04"
  keep_locally = true
}

resource "docker_container" "lb_node" {
  name    = "${var.project_prefix}-lb-01"
  image   = docker_image.ubuntu_node.image_id
  command = ["sleep", "infinity"]

  networks_advanced {
    name         = docker_network.private_vpc.name
    ipv4_address = "10.10.1.10"
  }

  ports {
    internal = 80
    external = 8080
  }
}

resource "docker_container" "web_nodes" {
  count   = 2
  name    = "${var.project_prefix}-web-0${count.index + 1}"
  image   = docker_image.ubuntu_node.image_id
  command = ["sleep", "infinity"]

  networks_advanced {
    name         = docker_network.private_vpc.name
    ipv4_address = "10.10.1.1${count.index + 1}"
  }
}
