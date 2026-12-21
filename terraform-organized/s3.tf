resource "aws_s3_bucket" "example" {
  bucket = "surya-tf-new-${data.aws_caller_identity.current.account_id}"

  tags = {
    Name        = "MyBucket"
    Environment = "Dev"
  }

}