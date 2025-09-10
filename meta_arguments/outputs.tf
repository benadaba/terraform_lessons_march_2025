output  "dp-bucket-names" {
    value = var.need_to_create_bucket ? aws_s3_bucket.dp-bucket[0].bucket : "No buckets created"
}

output  "dp-bucket-names1" {
    value = var.need_to_create_bucket ? aws_s3_bucket.dp-bucket.*.bucket : []
}


output  "dp-special-buckets-names" {
    value =  aws_s3_bucket.dp-special-buckets["bucket1"].bucket
}



output  "dp-special-buckets-names2" {
    value =  aws_s3_bucket.dp-special-buckets["bucket2"].bucket
}

output  "dp-special-buckets-names-all" {
    value = [ for bkt in aws_s3_bucket.dp-special-buckets : bkt.bucket ]
}

variable "aws_amis" {
  type = map
  default = {
    "us-east-1" = "ami-04b70fa74e45c3917"
    "us-west-2" = "ami-08012c0a9ee8e21c4"
    "us-east-2" = "ami-09040d770ffe2224f"
  }
}

output "ami_value" {
  value = lookup(var.aws_amis, "us-africa-1", "ami not found" )
}
