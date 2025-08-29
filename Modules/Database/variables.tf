variable "name" {
  description = "Prefix name for database resources"
  type        = string
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "appdb"
}

variable "db_username" {
  description = "Master DB username"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "Master DB password"
  type        = string
  sensitive   = true
}

variable "vpc_id" {
  description = "VPC where the DB will be created"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnets for DB subnet group"
  type        = list(string)
}

variable "app_sg_id" {
  description = "Security Group ID of the application (EC2) to allow DB access"
  type        = string
}

variable "tags" {
  description = "Tags applied to DB resources"
  type        = map(string)
  default     = {}
}
