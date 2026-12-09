output "alb_dns_name" {
  description = "Public DNS name of the personal application load balancer"
  value       = aws_lb.app.dns_name
}

output "application_url" {
  description = "HTTP URL of the personal application"
  value       = "http://${aws_lb.app.dns_name}"
}

output "ecr_repository_url" {
  description = "Personal ECR repository URL"
  value       = aws_ecr_repository.app.repository_url
}

output "rds_endpoint" {
  description = "Private endpoint of the personal PostgreSQL database"
  value       = aws_db_instance.app.address
}

output "rds_secret_arn" {
  description = "ARN of the RDS-managed master credentials secret"
  value       = aws_db_instance.app.master_user_secret[0].secret_arn
}
