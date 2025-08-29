output "vpc_id" {
  description = "VPC id"
  value       = aws_vpc.this.id
}

output "public_subnet_ids" {
  description = "List of public subnet ids"
  value       = [for s in aws_subnet.public : s.id]
}

output "private_subnet_ids" {
  description = "List of private subnet ids"
  value       = [for s in aws_subnet.private : s.id]
}

output "alb_sg_id" {
  description = "ALB security group id"
  value       = aws_security_group.alb_sg.id
}

output "app_sg_id" {
  description = "App servers security group id"
  value       = aws_security_group.app_sg.id
}

output "db_sg_id" {
  description = "DB security group id"
  value       = aws_security_group.db_sg.id
}
