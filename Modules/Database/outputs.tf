output "db_endpoint" {
  description = "The connection endpoint for the database"
  value       = aws_db_instance.db.endpoint
  sensitive   = true
}

output "db_name" {
  description = "The database name"
  value       = aws_db_instance.db.db_name
}

output "db_username" {
  description = "The master username for the database"
  value       = aws_db_instance.db.username
  sensitive   = true
}

output "db_sg_id" {
  description = "The security group ID for the database"
  value       = aws_security_group.db_sg.id
}
