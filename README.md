

---

````markdown
# Terraform AWS EC2 Example Project

## Overview
This project demonstrates how to use **Terraform** to create an **AWS EC2 instance** along with a **security group** in the default VPC. The configuration includes SSH and HTTP access, and outputs the public IP of the instance.

---

## Prerequisites
- Windows OS with **PowerShell**
- [Chocolatey](https://chocolatey.org/) installed
- AWS account with a **key pair** named `test`
- AWS CLI configured (optional but recommended)

---

## Installation

1. Install Terraform using Chocolatey:

```powershell
choco install terraform -y
terraform -version
````

2. Create a project folder and navigate into it:

```powershell
mkdir terraform-ec2
cd terraform-ec2
```

3. Create the Terraform configuration file:

```powershell
New-Item main.tf -ItemType File
```

---

## Terraform Configuration

The `main.tf` file includes:

* `terraform {}` → Configures Terraform and AWS provider version
* `provider "aws"` → Specifies AWS region
* `data "aws_vpc" "default"` → Fetches the default VPC
* `resource "aws_security_group"` → Creates a security group allowing SSH and HTTP
* `resource "aws_instance"` → Launches an EC2 instance using the defined AMI, key pair, and security group
* `output "ec2_public_ip"` → Displays the public IP of the instance

---

## Commands

### Initialize Terraform

```powershell
terraform init
```

### Plan Infrastructure

```powershell
terraform plan
```

### Apply Infrastructure

```powershell
terraform apply
```

Type `yes` to confirm creation.

### Check Output

```powershell
terraform output
```

Use the public IP to SSH into the instance:

```powershell
ssh -i "test.pem" ec2-user@<public-ip>
```

### Destroy Infrastructure

```powershell
terraform destroy
```

Type `yes` to confirm deletion.

---

## Scaling Instances

To create multiple EC2 instances dynamically, use the `count` argument in the EC2 resource:

```hcl
resource "aws_instance" "example" {
  count                  = 10
  ami                    = "ami-06b8679c701ff297c"
  instance_type          = "t2.micro"
  key_name               = "test"
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  tags = {
    Name        = "Terraform-EC2-${count.index + 1}"
    Environment = "Dev"
    CreatedBy   = "Terraform"
  }
}
```

---

## Notes

* Ensure your key pair exists in the specified AWS region (`us-east-2`).
* Always destroy resources after testing to avoid unnecessary charges.
* Terraform automatically manages resource dependencies and order of creation.

---

## Author

Created by **[Shashank]** as part of Terraform hands-on learning.


