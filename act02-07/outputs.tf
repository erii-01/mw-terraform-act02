output "vpc_id" {
  value = aws_vpc.mikroways_vpc.id
}

output "subnet_ids" {
  value = [aws_subnet.public_subnet_a.id, aws_subnet.public_subnet_b.id]
}

output "public_ip" {
  value = aws_instance.mikroways_instance.public_ip
}
