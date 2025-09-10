#01. string = text 
#"1"
variable "keypair_name" {
    description = "Name of the keypair to access"
    default = "April2024key1"
}

variable "suffix_for_resources"{
    description = "Suffix for resources"
    type = string
    default = "terraform-tf"
}

variable "instance_type" {
    description = "Type of instance"
    type = string
    default = "t2.micro"
}

variable "vpc_cidr" {
    description = "CIDR block for the VPC"
    type = string
    default = "10.0.0.0/16"
}

# 02. type = number
variable "egress_from_port" {
    description = "Egress from_port"
    type = number
    default = 0
}

variable "egress_to_port" {
    description = "Egress to_port"
    type = number
    default = 0
}

# 03. type = list
# variable "allowed_cidrs_in_priv_sg_db" {
#     description = "List of allowed CIDR blocks for private SG for DB"
#     type = list(string)
#     default = ["0.0.0.0/0", "10.0.2.0/24", "192.0.2.0/24"]
# }

variable "ports_to_allow" {
    description = "List of allowed numbers"
    type = list(number)
    #
    default = [443, 80, 22]
}


#04. map
# key -> pair 
variable "ports_to_allow_map"{
    type = map(number)
    default ={
     https = "443" #type casting. converting string to number or number to string.
     jenkins = "8080"
     http = 80
     ssh = 22
     nexus = 8081
    }
}

#05. boolean , true or false
variable "launch_map_ip" {
    description = "whether to launch with public ip or not"
    type = bool
    default = true
}

#06. set. contents are de-duplicated 
variable "allowed_cidrs_set" {
    description = "Set of allowed CIDR blocks for private SG for DB"
    type = set(string)
    default = ["443", "8080", "22", "8080"]
}

#07. object # 
# key -> pair -
# instance type = string
# securitygroups = list
# security group port = 80
variable "ports_to_allow_object"{
    type = object({
        https = string
        jenkins = string
        http = number
        ssh = number
    })
    default ={
     https = "443" 
     jenkins = "8080"
     http = 80
     ssh = 22
    }
}

#08. tuples. uses index to select items
variable "mixed_tuple" {
  description = "A tuple with different types"
  type = tuple([string, number, bool])
  default = ["t3.micro", 9000, true]
}

#09 . any
variable "any_type_at_all"{
    type = any
    default = 8081 #port number for nexus
}

variable "region" {
    default = "eu-west-2"
}

variable "vpc_Name" {
    description = "Name tag for resources"
    type = string
    default = "VPC-created-with-Terraform"
}

