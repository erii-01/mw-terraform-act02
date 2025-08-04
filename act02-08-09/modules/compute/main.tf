resource "aws_security_group" "mikroways_sg" {
  name        = "mikroways-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name         = "mikroways-sg"
  }
}

resource "aws_key_pair" "mikroways_key" {
  key_name   = "mikroways-key"
  public_key = file(var.public_key_path)
}

resource "aws_instance" "mikroways_instance" {
  ami                         = var.ami_id
  instance_type               = "t3.micro"
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.mikroways_sg.id]
  key_name                    = aws_key_pair.mikroways_key.key_name
  associate_public_ip_address = true
  user_data                   = <<-EOF
                #!/bin/bash
                yum update -y
                yum install -y httpd
                systemctl enable httpd
                systemctl start httpd
                echo "Mikroways Instance" > /var/www/html/index.html
                EOF
  tags = var.default_tags
}


