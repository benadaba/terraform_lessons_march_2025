#variable block for instance type
variable "instance_type" {
  type = string
  description = "the instance type used to create the instance"
  default = "t2.micro"
}

variable "ami" {
  type = string
  description = "the ami used for creating ec2-instances in the eu-west-2 region"
  default = "ami-004956a51465d7445"
}


variable "region"{
  type = string
  description = "region where we are creating our resources"
  default = "eu-west-2"
}



variable "keypair" {
  type = string
}