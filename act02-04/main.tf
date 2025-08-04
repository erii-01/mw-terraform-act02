resource "local_file" "inventory" {
  filename = "inventory.${var.inventory_format}"
  content = templatefile("./templates/inventory.${var.inventory_format}.tftpl", {
    hosts      = local.hosts
    databases  = local.databases
    webservers = local.webservers
    all_hosts  = local.all_hosts
  })
}