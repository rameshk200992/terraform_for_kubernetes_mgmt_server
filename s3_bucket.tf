resource "aws_s3_bucket" "bucket" {
  bucket = "rameshk33550"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}