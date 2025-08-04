variable "vms" {
  type = map(object({
    hostname = string
    ip_address = string
  }))
  default = {
    "vm-01" = { hostname = "vm-01", ip_address = "192.168.122.101" }
    "vm-02" = { hostname = "vm-02", ip_address = "192.168.122.102" }
    "vm-03" = { hostname = "vm-03", ip_address = "192.168.122.103" }
  }
}

variable "root_pass" {
  type = string
  default = "mikroways"
}

# El tamaño del disco de la VM en bytes (ej. 2 GB)
variable "rootdiskBytes" {
  type = string
  default = "2147483648" 
}
  