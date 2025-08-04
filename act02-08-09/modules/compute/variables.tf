variable "aws_region" {
  default = "us-east-1"
}

variable "vpc_id" {
  description = "El ID de la VPC donde se creará el Security Group."
  type        = string
}

variable "subnet_id" {
  description = "El ID de la subred donde se lanzará la instancia EC2."
  type        = string
}

variable "ami_id" {
  description = "El ID de la AMI para la instancia EC2."
  type        = string
}

variable "public_key_path" {
  description = "Ruta al archivo de la clave pública SSH"
  default     = "~/.ssh/id_ed25519.pub"
}

variable "default_tags" {
  type = map(string)
}



