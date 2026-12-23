output "db_endpoint" {
  description = "RDS database hostname"
  value       = aws_db_instance.infrahash_db.address
}

output "db_name" {
  description = "PostgreSQL database name"
  value       = aws_db_instance.infrahash_db.db_name
}

output "db_username" {
  description = "Database master username"
  value       = aws_db_instance.infrahash_db.username
}

output "db_password" {
  description = "Generated database master password"
  value       = random_password.infrahash_db_password.result
  sensitive   = true
}

output "db_secret_arn" {
  description = "ARN of the database credentials secret"
  value       = aws_secretsmanager_secret.infrahash_db_secret.arn
}

output "rds_security_group_id" {
  description = "Security group ID associated with RDS"
  value       = aws_security_group.rds_sg.id
}