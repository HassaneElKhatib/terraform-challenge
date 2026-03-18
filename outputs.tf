output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "external_alb_dns" {
  description = "DNS name of the external ALB"
  value       = aws_lb.external.dns_name
}

output "internal_alb_dns" {
  description = "DNS name of the internal ALB (bonus)"
  value       = aws_lb.internal.dns_name
}

output "bastion_public_ip" {
  description = "Public IP of the bastion host"
  value       = aws_instance.bastion.public_ip
}

output "ssm_parameter_db_password" {
  description = "SSM parameter path for the database password"
  value       = aws_ssm_parameter.db_password.name
}

output "ssm_parameter_app_environment" {
  description = "SSM parameter path for the app environment"
  value       = aws_ssm_parameter.app_environment.name
}
