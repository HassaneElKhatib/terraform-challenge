# SSM Parameters
resource "aws_ssm_parameter" "db_password" {
  name        = "/${var.project_name}/database/password"
  description = "Database password for the application"
  type        = "SecureString"
  value       = var.db_password
  tags        = { Name = "${var.project_name}-db-password" }
}

resource "aws_ssm_parameter" "app_environment" {
  name        = "/${var.project_name}/app/environment"
  description = "Application environment"
  type        = "String"
  value       = var.app_environment
  tags        = { Name = "${var.project_name}-app-environment" }
}

# IAM Role for EC2 to read SSM Parameters
resource "aws_iam_role" "ec2_ssm_role" {
  name = "${var.project_name}-ec2-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
    }]
  })

  tags = { Name = "${var.project_name}-ec2-ssm-role" }
}

resource "aws_iam_role_policy" "ssm_read_policy" {
  name = "${var.project_name}-ssm-read-policy"
  role = aws_iam_role.ec2_ssm_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "ssm:GetParameter",
        "ssm:GetParameters",
        "ssm:GetParametersByPath"
      ]
      Resource = "arn:aws:ssm:${var.aws_region}:*:parameter/${var.project_name}/*"
    }]
  })
}

resource "aws_iam_instance_profile" "ec2_ssm_profile" {
  name = "${var.project_name}-ec2-ssm-profile"
  role = aws_iam_role.ec2_ssm_role.name
}
