output "instance_id" {
  description = "ID of the imported EC2 instance."
  value       = aws_instance.existing.id
}

output "public_ip" {
  description = "Public IP address of the imported EC2 instance."
  value       = aws_instance.existing.public_ip
}

output "content" {
  description = "Content of the created file."
  value       = local_file.test1.content
}