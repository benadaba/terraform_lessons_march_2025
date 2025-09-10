variable "region"{
    type = string
    description = "region where we are creating our resources"
    default = "us-east-2"
}

variable "existing_security_groups_id" {
  type = list(string)
  default = ["sg-0e305c19f402391a7","sg-979d1cfa"]
}

variable "keypair" {
  type = string
  default = "ubuntukey-us-east-2"
}

variable instance_type {
  type = string
  default = "t3.micro"
}

variable workspace_variable {
  type = string
  default = "special-workspace-variable"
}