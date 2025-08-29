variable "name" {
  description = "Prefix for naming resources in this module"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.10.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets"
  type        = list(string)
  default     = ["10.10.1.0/24", "10.10.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets"
  type        = list(string)
  default     = ["10.10.11.0/24", "10.10.12.0/24"]
}

variable "enable_nat" {
  description = "Whether to create NAT Gateway for private subnets"
  type        = bool
  default     = false
}

variable "ssh_access_cidr" {
  description = "CIDR allowed for SSH access to app servers"
  type        = string
  default     = "0.0.0.0/0"
}

variable "tags" {
  description = "Map of tags to apply to all resources"
  type        = map(string)
  default     = {}
}
