variable "aws_region" {
  type        = string
  description = "AWS region to deploy into"
  default     = "us-east-1"
}

variable "env" {
  type        = string
  description = "Environment name"
  default     = "dev"
}

variable "app_name" {
  type        = string
  description = "Application name"
  default     = "payments-app"
}

variable "data_bucket_name" {
  type        = string
  description = "Globally-unique S3 bucket name for sensitive data"
}

variable "log_bucket_name" {
  type        = string
  description = "Globally-unique S3 bucket name for access logs"
}

variable "cloudtrail_bucket_name" {
  type        = string
  description = "Globally-unique S3 bucket name for CloudTrail logs"
}

variable "allowed_principal_arn" {
  type        = string
  description = "Principal allowed to assume the app role (e.g., an EC2 role, EKS IRSA role, or CI role)"
}