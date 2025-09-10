resource "aws_security_group" "allow_tls" {
  name        = "allow_tls"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.my-vpc1.id

  dynamic "ingress" {
     for_each = var.ports_to_allow_map
     content {
        description = ingress.key
        from_port   = ingress.value
        to_port     = ingress.value
        protocol    = "tcp"
        cidr_blocks = local.all_traffic_cidr_for_sg
     }

  }

  #egress rule to allow all outbound traffic
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    Name = "sg-terraform-allow_tls"
  }
}



resource "aws_vpc_security_group_ingress_rule" "allow_ssh_from_all" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = "${var.ports_to_allow[2]}"
  ip_protocol       = "tcp"
to_port             = var.ports_to_allow[2]
  description       = "allow ssh from anywhere"
}


resource "aws_security_group" "private_sg_for_db" {
  name        = "allow_private_db_access"
  description = "allow_from_public frontent _instances in our vpc"
  vpc_id      = aws_vpc.my-vpc1.id

  ingress {
    description = "https"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    security_groups = [aws_security_group.allow_tls.id]
  }
  
  #egress rule to allow all outbound traffic
  egress {
    from_port        = var.egress_from_port
    to_port          = var.egress_to_port
    protocol         = "-1"
    # cidr_blocks      = var.allowed_cidrs_in_priv_sg_db
    cidr_blocks = ["0.0.0.0/0", "10.0.2.0/24", "192.0.2.0/24"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    Name = "sg-terraform-private_db"
  }
}


# resource "aws_security_group" "allow_tls_original_version" {
#   name        = "allow_tls"
#   description = "Allow TLS inbound traffic and all outbound traffic"
#   vpc_id      = aws_vpc.my-vpc1.id

#   ingress {
#     description = "https"
#     from_port   = var.ports_to_allow_map["https"] #map type variable
#     to_port     = var.ports_to_allow_map["https"]
#     protocol    = "tcp"
#     cidr_blocks = local.all_traffic_cidr_for_sg

#   }

# # CTRL + /  gives comment shortcut. when it is commented , it will not be run /executed
#   # ingress {
#   #   description = "ssh"
#   #   from_port   = var.ports_to_allow_map["ssh"] 
#   #   to_port     = var.ports_to_allow_map["ssh"]
#   #   protocol    = "tcp"
#   #   cidr_blocks = ["0.0.0.0/0"]

#   # }

#    ingress {
#     description = "http"
#     from_port   = var.ports_to_allow_object["http"] #object type variable
#     to_port     = var.ports_to_allow_object["http"]
#     protocol    = "tcp"
#     cidr_blocks = local.all_traffic_cidr_for_sg
#   }

#   ingress {
#     description = "sonarqube"
#     from_port = var.mixed_tuple[1]
#     to_port  = var.mixed_tuple[1]
#     protocol = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]
#   }

#   ingress {
#     description = "jenkins"
#     from_port   = tolist(var.allowed_cidrs_set)[2] #set type variable
#     to_port     = tolist(var.allowed_cidrs_set)[2]
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]

#   }

#    ingress {
#     description = "nexus"
#     from_port   = var.any_type_at_all
#     to_port     = var.any_type_at_all
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]

#   }
  

#   #egress rule to allow all outbound traffic
#   egress {
#     from_port        = 0
#     to_port          = 0
#     protocol         = "-1"
#     cidr_blocks      = ["0.0.0.0/0"]
#     ipv6_cidr_blocks = ["::/0"]
#   }

#   tags = {
#     Name = "sg-terraform-allow_tls"
#   }
# }