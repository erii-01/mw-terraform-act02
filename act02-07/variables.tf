variable "aws_region" {
  default = "us-east-1"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_key_path" {
  description = "Ruta al archivo de la clave pública SSH"
  default     = "~/.ssh/id_ed25519.pub"
}

