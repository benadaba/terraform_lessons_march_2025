# resource "aws_instance" "web" {
#  ami                   = data.aws_ami.ubuntu.id
#   instance_type        = var.instance_type
#   key_name             = aws_key_pair.apache-key.key_name

#   provisioner "local-exec" {
#     # command = "echo The server's IP address is ${self.private_ip}"
#     command = "ls -ltr"
#   }
#   tags = {Name = "ec2-instance-PROVISIOER-1"}
# }

# resource "aws_instance" "local-provisioner-with-new-ec2" {
#  ami                    = data.aws_ami.ubuntu.id
#   instance_type          = var.instance_type

#   provisioner "local-exec" {
#     # command = "echo The server's IP address is ${self.private_ip}"
#     command = "echo ${self.private_ip} > ip_address.txt"
#   }

#   tags = {Name = "ec2-NEW-EC2"}
# }


# resource "aws_instance" "local-provisioner" {
#  ami                    = data.aws_ami.ubuntu.id
#   instance_type          = var.instance_type

#   provisioner "local-exec" {
#     # command = "echo The server's IP address is ${self.private_ip}"
#     command = "echo ${self.private_ip} > ip_address.txt"
#   }

#   tags = {Name = "ec2-instance-PROVISIOER"}
# }

# data "aws_key_pair" "apache-key" {
#   key_name   = "apache_key"
#   public_key = file("${path.module}/id_rsa.pub")
# }



# resource  "null_resource" "null-provisioner" {

#   provisioner "local-exec" {
#     # command = "echo The server's IP address is ${self.private_ip}"
#     command = "echo ${aws_instance.web.public_ip} > ip_address_from_null_resource.txt"
#   }

# }



# resource  "null_resource" "null-provisioner-with-new-ec2" {
#     depends_on = [ aws_instance.local-provisioner-with-new-ec2 ]

#   provisioner "local-exec" {
#     # command = "echo The server's IP address is ${self.private_ip}"
#     command = "echo ${aws_instance.local-provisioner-with-new-ec2.public_ip} > ip_address_from_null_resource.txt"
#   }
# }

# resource "null_resource" "instance_apache"{
#   depends_on = [ aws_instance.web ]
#   connection {
#     type  = "ssh"
#     host = aws_instance.web.public_ip
#     user = "ubuntu"
#     private_key =file("${path.module}/id_rsa")

#   }

#   provisioner "remote-exec"{
#     inline = [
#         "sudo apt-get update -y",
#         "sudo apt-get install -y apache2",
#         "sudo systemctl start apache2",
#         "sudo systemctl enable apache2"
#     ]
#   }


# }


# output "link_to_apache-website" {
#     value = "http://${aws_instance.web.public_ip}"
# }

# output "dns_to_apache-website" {
#     value = "http://${aws_instance.web.public_dns}"
# }