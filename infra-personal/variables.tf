variable "aws_region" {
  description = "AWS region for the personal portfolio deployment"
  type        = string
  default     = "ca-central-1"
}

variable "image_tag" {
  description = "Docker image tag deployed to ECS"
  type        = string
  default     = "latest"
}

variable "db_name" {
  description = "PostgreSQL application database name"
  type        = string
  default     = "userdb"
}

variable "db_username" {
  description = "PostgreSQL application database username"
  type        = string
  default     = "appuser"
}
