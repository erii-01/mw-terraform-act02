variable "inventory_format" {
  type        = string
  default     = "yml"
  description = "Elige el formato del inventario: 'ini' o 'yml'."
  validation {
    condition     = contains(["ini", "yml"], var.inventory_format)
    error_message = "El formato de inventario debe ser 'ini' o 'yml'."
  }
}