variable "aws_region" {
  description = "AWS region where the infrastructure will be deployed"
  type        = string
}

variable "project_name" {
  description = "Project name"
  type        = string
}

variable "state_bucket_name" {
  description = "Globally unique S3 bucket name for Terraform state"
  type        = string
}