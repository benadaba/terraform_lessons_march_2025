module "ec2_infrastructure" {
    source = "../ec2_child_module"
    instance_type = var.instance_type
    keypair = var.keypair

}