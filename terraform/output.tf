# output "file" {
#   value = local_file.pet.filename
# }
output "bucket_name" {
  value = aws_s3_bucket.example.bucket
}