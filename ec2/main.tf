# 01. Create EC2 
resource "aws_instance" "jenkins" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  key_name = "April2024key1"
  security_groups = ["ssh-http-https-sg", "mydatapandas-sg"]

  tags = {
    Name = "Jenkins-Server-From-Terraform"
    Createdby = "Terraform"
  }
}

# # 02. Create EC2 
# resource "aws_instance" "sonar" {
#   ami           = data.aws_ami.ubuntu.id
#   instance_type = "ami-0de716d6197524dd9" #london region ami
#   key_name = "April2024key1"

#   tags = {
#     Name = "Jenkins-Server-From-Terraform"
#     Createdby = "Terraform"
#   }
# }


# CREATING VPC.
