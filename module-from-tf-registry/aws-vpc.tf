module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.0.1"
  name = "vpc-datapandas-module"
  cidr = "100.0.0.0/16"
    azs             = ["eu-west-2a", "eu-west-2b", "eu-west-2c"]
  public_subnets  = ["100.0.101.0/24", "100.0.102.0/24", "100.0.103.0/24"]
  private_subnets = ["100.0.1.0/24", "100.0.2.0/24", "100.0.3.0/24"]
  enable_nat_gateway = true
}

output "vpc_id" {
    value = module.vpc.vpc_id
}

resource aws_instance "web" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro"
#   subnet_id     = element(module.vpc.public_subnets, 0)
 subnet_id =   module.vpc.public_subnets[0]
  tags = {
    Name = "Instance-from-module"
  }
}