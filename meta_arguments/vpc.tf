

#01. aws vpc
resource "aws_vpc" "my-vpc1" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = var.launch_map_ip
  enable_dns_support   = var.launch_map_ip

  tags = {
    Name = "VPC-created-with-Terraform"
  }

}

#02. public subnet 1
resource "aws_subnet" "pub_sub1" {
  vpc_id                  = aws_vpc.my-vpc1.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = var.launch_map_ip

  tags = {
    Name = "pub-sub-1-Terraform"
  }
}

#03. public subnet 2
resource "aws_subnet" "pub_sub2" {
  vpc_id                  = aws_vpc.my-vpc1.id
  cidr_block              = "10.0.2.0/24"
  map_public_ip_on_launch = var.launch_map_ip

  tags = {
    Name = "pub-sub-2-Terraform"
  }
}


#04. pub route-table 
resource "aws_route_table" "pub_rtb_tf" {
  vpc_id = aws_vpc.my-vpc1.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw-tf.id
  }

  tags = {
    Name = "pub-rtb-terraform"
  }
}

#05. igw 
resource "aws_internet_gateway" "gw-tf" {
  vpc_id = aws_vpc.my-vpc1.id

  tags = {
    Name = "igw-terraform"
  }
}

#06. public_subnet1 rtb associaton
resource "aws_route_table_association" "pub-sub1-rtb-assoc" {
  subnet_id      = aws_subnet.pub_sub1.id
  route_table_id = aws_route_table.pub_rtb_tf.id
}


#07. public_subnet2 rtb associaton
resource "aws_route_table_association" "pub-sub2-rtb-assoc" {
  subnet_id      = aws_subnet.pub_sub2.id
  route_table_id = aws_route_table.pub_rtb_tf.id
}

#=========================
# PRIVATE NETWORKS - APPLICATION TIER
#=========================

#08. private sub1
resource "aws_subnet" "priv_sub1" {
  vpc_id     = aws_vpc.my-vpc1.id
  cidr_block = "10.0.3.0/24"

  tags = {
    Name = "priv_sub1-terraform"
  }
}

#09. private sub2
resource "aws_subnet" "priv_sub2" {
  vpc_id     = aws_vpc.my-vpc1.id
  cidr_block = "10.0.4.0/24"

  tags = {
    Name = "priv_sub2-terraform"
  }
}


#=========================
# PRIVATE NETWORKS - DATABASE TIER
#=========================

#10. private-db sub1
resource "aws_subnet" "priv_db_sub1" {
  vpc_id     = aws_vpc.my-vpc1.id
  cidr_block = "10.0.5.0/24"

  tags = {
    Name = "priv_db_sub1-terraform"
  }
}

#11. private db sub2
resource "aws_subnet" "priv_db_sub2" {
  vpc_id     = aws_vpc.my-vpc1.id
  cidr_block = "10.0.6.0/24"

  tags = {
    Name = "priv_db_sub2-terraform"
  }
}

#12. nat gateway
resource "aws_nat_gateway" "nat_gw_tf" {
  allocation_id = aws_eip.eip-tf.id
  subnet_id     = aws_subnet.pub_sub1.id

  tags = {
    Name = "nat_gw_tf-terraform"
  }

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.gw-tf]
}

resource "aws_eip" "eip-tf" {
  domain = "vpc"
  tags = {
    Name = "eip-tf"
  }
}

#13. priv route_table
resource "aws_route_table" "priv_rtb_terraform" {
  vpc_id = aws_vpc.my-vpc1.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_gw_tf.id

  }

  tags = {
    Name = "priv_rtb_terraform"
  }

}

#14. private sub1 priv rtb association
resource "aws_route_table_association" "priv_sub1_rtb_assoc" {
  subnet_id      = aws_subnet.priv_sub1.id
  route_table_id = aws_route_table.priv_rtb_terraform.id
}

# #15. private sub2 priv rtb association
resource "aws_route_table_association" "priv_sub2_rtb_assoc" {
  subnet_id      = aws_subnet.priv_sub2.id
  route_table_id = aws_route_table.priv_rtb_terraform.id
}

#16. private db sub1 priv rtb association
resource "aws_route_table_association" "priv_db_sub1_rtb_assoc" {
  subnet_id      = aws_subnet.priv_db_sub1.id
  route_table_id = aws_route_table.priv_rtb_terraform.id
}

# #15. private db sub2 priv rtb association
resource "aws_route_table_association" "priv_db_sub2_rtb_assoc" {
  subnet_id      = aws_subnet.priv_db_sub2.id
  route_table_id = aws_route_table.priv_rtb_terraform.id
}
