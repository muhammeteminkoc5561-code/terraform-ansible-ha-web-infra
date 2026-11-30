resource "local_file" "ansible_inventory" {
  content = templatefile("${path.module}/templates/inventory.tpl", {
    lb_name   = docker_container.lb_node.name
    web_names = docker_container.web_nodes[*].name
  })
  filename = "${path.module}/../ansible/inventory/hosts.ini"
}

output "load_balancer_url" {
  value = "http://localhost:8080"
}
