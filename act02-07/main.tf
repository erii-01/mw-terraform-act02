provider "aws" {
  region = var.aws_region
}

resource "aws_vpc" "mikroways_vpc" {
  cidr_block = var.vpc_cidr

  tags = {
    Name         = "mikroways-vpc"
    Organization = "Mikroways"
  }
}

resource "aws_subnet" "public_subnet_a" {
  vpc_id                  = aws_vpc.mikroways_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "${var.aws_region}a"
  map_public_ip_on_launch = true

  tags = {
    Name         = "public-subnet-a"
    Organization = "Mikroways"
  }
}

resource "aws_subnet" "public_subnet_b" {
  vpc_id                  = aws_vpc.mikroways_vpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "${var.aws_region}b"
  map_public_ip_on_launch = true

  tags = {
    Name         = "public-subnet-b"
    Organization = "Mikroways"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.mikroways_vpc.id

  tags = {
    Name         = "mikroways-igw"
    Organization = "Mikroways"
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.mikroways_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name         = "public-rt"
    Organization = "Mikroways"
  }
}

resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.public_subnet_a.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "b" {
  subnet_id      = aws_subnet.public_subnet_b.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_security_group" "mikroways_sg" {
  name        = "mikroways-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = aws_vpc.mikroways_vpc.id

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
    Organization = "Mikroways"
  }
}

resource "aws_key_pair" "mikroways_key" {
  key_name   = "mikroways-key"
  public_key = file(var.public_key_path)

  tags = {
    Organization = "Mikroways"
  }
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

resource "aws_instance" "mikroways_instance" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public_subnet_a.id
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

  tags = {
    Name         = "mikroways-ec2"
    Organization = "Mikroways"
  }
}
