# Project/environment name
variable "name" {
  description = "Project/environment prefix"
  type        = string
  default     = "dev" # change to "prod" in prod environment
}

# AWS region
variable "region" {
  description = "AWS region"
  type        = string
  default     = "eu-west-1"
}

# Key pair for SSH
variable "key_name" {
  description = "Key pair for SSH access to EC2"
  type        = string
}

# Allowed SSH source (your IP)
variable "ssh_access_cidr" {
  description = "CIDR allowed to SSH into EC2"
  type        = string
  default     = "0.0.0.0/0"
}

# Database master password
variable "db_password" {
  description = "Database master password"
  type        = string
  sensitive   = true
}

# Tags map
variable "tags" {
  description = "Map of tags applied to all resources"
  type        = map(string)
  default     = {
    Environment = "prod"
  }
}
