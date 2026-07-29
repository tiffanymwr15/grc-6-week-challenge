variable "region" {
  type        = string
  description = "AWS region for CloudTrail home region and Security Hub."
  default     = "us-east-1"
}

variable "aws_profile" {
  type        = string
  description = "Named AWS CLI/SDK profile."
  default     = "grcengtest-1"
}

variable "project_name" {
  type        = string
  description = "Short project identifier used in resource names and tags."
  default     = "grc-challenge"
  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,20}$", var.project_name))
    error_message = "project_name must be 3-21 lowercase alphanumerics or hyphens, starting with a letter."
  }
}

variable "environment" {
  type        = string
  description = "Deployment environment tag value."
  default     = "dev"
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be one of: dev, staging, prod."
  }
}
