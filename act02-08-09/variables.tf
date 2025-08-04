variable "aws_region" {
  description = "La región de AWS donde se desplegarán los recursos."
  type        = string 
  default = "us-east-1"
}

variable "vpc_cidr" {
  description = "El bloque CIDR para la VPC principal."
  type        = string 
  default = "10.0.0.0/16"
}

variable "public_key_path" {
  description = "Ruta al archivo de la clave pública SSH"
  type        = string 
  default     = "~/.ssh/id_ed25519.pub"
}