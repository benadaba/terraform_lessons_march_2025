



data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "our_ansible_instance" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.pub_sub1.id
  key_name               = var.keypair_name
  vpc_security_group_ids = [aws_security_group.allow_tls.id]


  tags = {
    Name = local.ec2_tag
  }
}

resource "aws_instance" "private_server_for_db" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.mixed_tuple[0] #accessing tuple type variable
  subnet_id              = aws_subnet.priv_sub1.id
  key_name               = var.keypair_name
  vpc_security_group_ids = [aws_security_group.private_sg_for_db.id]


  tags = {
    Name = "private_server_for_db-${var.suffix_for_resources}"
    ReformattedName= local.ec2_tag
  }
}

resource "aws_instance" "our_ansible_instance2" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  subnet_id     = aws_subnet.pub_sub1.id
  key_name      = var.keypair_name

  vpc_security_group_ids = [aws_security_group.allow_tls.id]
  tags = {
    Name = "ec2-instance-terraform2"
  }
}

data "aws_region" "current" {}

# data "aws_availability_zone" "example" {
#   name = "eu-west-2a"
# } 

output "region" {
  value = data.aws_region.current.name
}


# output "az" {
#   value = data.aws_availability_zone.example.name
# }

output "ip_address" {
  value = aws_instance.our_ansible_instance.public_ip
}