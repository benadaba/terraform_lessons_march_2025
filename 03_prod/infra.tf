module "ec2_infrastructure" {
    source = "../ec2_child_module"
    instance_type ="t2.xlarge"
    count = 3
    keypair = var.keypair
}