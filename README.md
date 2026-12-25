# Assignment 3: Terraform Practice

Terraform configuration that creates the following on AWS (ap-southeast-2):

- One EC2 instance (t3.micro, Amazon Linux 2023)
- One MySQL RDS instance (db.t3.micro)
- One S3 bucket

## Usage

    terraform init
    terraform plan
    terraform apply
    terraform destroy

Do not commit Terraform state files to this repository.
