locals {
  #calculating and deriving value
  # ec2_tag = "ec2-instance-${var.suffix_for_resources}-${data.aws_region.current.name}-${data.aws_availability_zone.example.name}"
   ec2_tag = "ec2-instance-${var.suffix_for_resources}-${data.aws_region.current.name}"
  all_traffic_cidr_for_sg = ["0.0.0.0/0"]
}