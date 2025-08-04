terraform {
  required_providers {
    libvirt = {
        source = "dmacvicar/libvirt"
        version = "0.8.1"
    }
  }
  required_version = "~> 1.10.0"
}

resource "libvirt_volume" "template" {
  name = "ubuntu2404-tpl.qcow2"
  pool = "default"
  source = "https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"
  format = "qcow2"
}

# Crea un nuevo disco para cada VM usando el Linked Clone.
resource "libvirt_volume" "os_image" {
  for_each = var.vms
  name = "${each.value.hostname}.qcow2"
  pool = "default"
  size = var.rootdiskBytes

 # Apunta al nombre del volumen base descargado
  base_volume_pool = resource.libvirt_volume.template.pool
  base_volume_name = resource.libvirt_volume.template.name
}


locals {
  cloudinit_tpl = <<EOF
#cloud-config
hostname: $${hostname}
create_hostname_file: true
ssh_authorized_keys:
  - $${ssh}
ssh_pwauth: True
chpasswd:
  list: |
    root:$${root_pass}
  expire: False
EOF
}

# Crea disco de cloud-init para cada VM
resource "libvirt_cloudinit_disk" "vm" {
  for_each = var.vms
  name = "cloudinit-${each.value.hostname}.iso"
  user_data = templatestring(local.cloudinit_tpl, {
    hostname  = each.value.hostname
    root_pass = var.root_pass
    ssh = file("~/.ssh/id_ed25519.pub")
  })
}


# Virtual-Machine(s)
resource "libvirt_domain" "vm" {
  for_each = var.vms
  name   = each.value.hostname
  memory = "2048"
  vcpu   = 2
  autostart = false

  # Apunta al disco Linked Clone que se acaba de crear
  disk { volume_id = libvirt_volume.os_image[each.key].id }
  cloudinit = libvirt_cloudinit_disk.vm[each.key].id

  network_interface {
    network_name = "default"
    wait_for_lease = true
  }

  console {
    type = "pty"
    target_type = "serial"
    target_port = "0"
  }
}

output "vm_ips" {
  value = { for key, vm in libvirt_domain.vm : key => vm.network_interface[0].addresses[0] }
}