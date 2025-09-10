resource "aws_s3_bucket" "dp-bucket" {
 count  = var.need_to_create_bucket ? 3 : 0 
  bucket = "dp-bucket-1234567${count.index}"

  tags = {
    Name        = "dp-bucket-1234567${count.index}"
    Environment = "Dev"
  }
}

resource "aws_s3_bucket" "dp-special-buckets"{
    for_each = var.bucket_names
    bucket = each.value
    tags = {
      Name        = each.value
      Environment = "Dev"
    }
}

resource "aws_s3_bucket" "dp-bucket-list" {
    count = var.buckets_names_list == null ? 0 : length(var.buckets_names_list)
    # count = length(var.buckets_names_list) == 0 ? 0 : length(var.buckets_names_list)
    bucket = var.buckets_names_list[count.index]
    tags = {
        Name = var.buckets_names_list[count.index]
        Environment = "Dev"
    }

}