# Terraform Multi-Environment Web App Infrastructure

This project provisions a simple web application infrastructure on AWS using Terraform with a modular and multi-environment setup.

## Architecture
- **Networking**: VPC, subnets, internet gateway, route tables
- **Compute**: Application Load Balancer (ALB), Auto Scaling Group with EC2 instances
- **Database**: RDS MySQL
- **Environments**: Separate configurations for `dev` and `prod`

## Project Structure
