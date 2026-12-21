# resource "aws_instance" "web" {
#   ami           = var.ec2_ami_id
#   instance_type = var.ec2_instance_type
#   count        = length(var.webservers)
#   tags = {
#     Name = "web-${count.index + 1}"
#   }
# }