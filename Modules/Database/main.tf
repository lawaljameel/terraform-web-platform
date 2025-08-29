resource "aws_db_instance" "db" {
  identifier        = "${var.name}-db"
  engine            = "mysql"               
  engine_version    = "8.0"                 
  instance_class    = "db.t3.micro"         
  allocated_storage = 20                    

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password
  port     = 3306

  # Place inside private subnet(s)
  db_subnet_group_name = aws_db_subnet_group.db_subnets.name
  vpc_security_group_ids = [aws_security_group.db_sg.id]

  skip_final_snapshot = true   
  publicly_accessible = false 
  multi_az            = false 
  storage_encrypted   = false  

  tags = merge(var.tags, { Name = "${var.name}-db" })
}

# Subnet group for DB (private subnets only)
resource "aws_db_subnet_group" "db_subnets" {
  name       = "${var.name}-db-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = merge(var.tags, { Name = "${var.name}-db-subnet-group" })
}

# Security group for DB
resource "aws_security_group" "db_sg" {
  name        = "${var.name}-db-sg"
  description = "Allow DB access from app servers"
  vpc_id      = var.vpc_id

  ingress {
    description = "MySQL access from app SG"
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    security_groups = [var.app_sg_id] # only allow from app EC2 SG
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.tags, { Name = "${var.name}-db-sg" })
}
