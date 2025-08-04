terraform {
  required_providers {
    libvirt = {
      source = "dmacvicar/libvirt"
      version = "~> 0.8.3" 
    }
  }
}

provider "libvirt" {
  uri = "qemu:///system"
}

data "libvirt_node_info" "node" {
}

output "node_info" {
  value = data.libvirt_node_info.node
}