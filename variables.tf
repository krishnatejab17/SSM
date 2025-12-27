variable "aws_region" {
  default = "us-east-1"
}

variable "project" {
  default = "ssm-ecs"
}

variable "environment" {
  default = "prod"
}

variable "ecr_repo_url" {
  description = "ECR repo URL"
}
