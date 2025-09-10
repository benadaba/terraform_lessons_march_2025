module "our-vpc" {
    source = "../vpc"
    vpc_cidr = "178.12.0.0/16"
    # allowed_cidrs_in_priv_sg_db = ["178.0.0.0/24"]
    vpc_Name = "new-vpc-name"
}

output "vpc_id" {
    value = module.our-vpc.the_id_of_the_vpc
}

resource "aws_subnet" "main" {
  vpc_id     = module.our-vpc.the_id_of_the_vpc
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "subnet-SUNSHINE-terraform"
  }
}
