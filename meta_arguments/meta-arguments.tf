resource "aws_instance" "ec2_counts_instances" {
  count                  = 3
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.pub_sub1.id
  key_name               = var.keypair_name
  vpc_security_group_ids = [aws_security_group.allow_tls.id]


  tags = {
    Name = "EC2-COUNTS-${count.index}"
  }
}

resource "aws_instance" "ec2_counts_instances-no-count" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.pub_sub1.id
  key_name               = var.keypair_name
  vpc_security_group_ids = [aws_security_group.allow_tls.id]


  tags = {
    Name = "EC2-NO-COUNTS"
  }
}


output "ip_address_of_first_instance"{
    value = aws_instance.ec2_counts_instances[0].public_ip
}


#splat to get all items from the count list/index.
output "ip_of_all_instances"{
    value = aws_instance.ec2_counts_instances.*.public_ip
}