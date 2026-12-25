terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2" # Sydney
}

# Latest Amazon Linux 2023 AMI
data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

# 1. EC2 instance
resource "aws_instance" "web" {
  ami           = data.aws_ssm_parameter.al2023.value
  instance_type = "t3.micro"

  tags = {
    Name = "assignment3-ec2"
  }
}

# 2. MySQL RDS instance
resource "aws_db_instance" "mysql" {
  identifier        = "assignment3-mysql"
  engine            = "mysql"
  engine_version    = "8.4"
  instance_class    = "db.t3.micro"
  allocated_storage = 20
  db_name           = "assignmentdb"
  username          = "admin"

  # AWS stores the password in Secrets Manager, so none is written in the code
  manage_master_user_password = true

  publicly_accessible     = false
  backup_retention_period = 0
  skip_final_snapshot     = true
}

# 3. S3 bucket (AWS adds a unique suffix to the name)
resource "aws_s3_bucket" "bucket" {
  bucket_prefix = "assignment3-bucket-"
}

output "ec2_instance_id" {
  value = aws_instance.web.id
}

output "ec2_public_ip" {
  value = aws_instance.web.public_ip
}

output "rds_endpoint" {
  value = aws_db_instance.mysql.endpoint
}

output "s3_bucket_name" {
  value = aws_s3_bucket.bucket.bucket
}
