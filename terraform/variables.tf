variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "CloudSphere-Enterprise"
}

variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "development"
}
