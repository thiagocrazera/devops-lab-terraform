output "ec2_public_ip" {
  description = "IP público do EC2"
  value       = aws_instance.web.public_ip
}

output "ec2_public_dns" {
  description = "DNS público do EC2"
  value       = aws_instance.web.public_dns
}

output "vpc_id" {
  description = "ID da VPC criada"
  value       = aws_vpc.main.id
}
