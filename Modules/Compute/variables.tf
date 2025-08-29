variable "name" {
  description = "Prefix for resource names"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "vpc_id" {
  description = "VPC where the security group will be created"
  type        = string
}

variable "key_name" {
  description = "Key pair name for SSH access"
  type        = string
}

variable "ssh_access_cidr" {
  description = "CIDR allowed to SSH into EC2 (your IP/32)"
  type        = string
  default     = "0.0.0.0/0" # change in real usage
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}

variable "public_subnets" {
  description = "List of public subnet IDs for ALB"
  type        = list(string)
}

variable "private_subnets" {
  description = "List of private subnet IDs for ASG/instances"
  type        = list(string)
}

variable "alb_sg_id" {
  description = "Security Group ID for the ALB"
  type        = string
}

variable "app_sg_id" {
  description = "Security Group ID for the App servers"
  type        = string
}

variable "db_sg_id" {
  description = "Security Group ID for the Database"
  type        = string
}
