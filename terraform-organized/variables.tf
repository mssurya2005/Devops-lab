variable "aws_region" {
  description = "AWS region containing the EC2 instance."
  type        = string
  default     = "us-west-2"
}

variable "ec2_ami_id" {
  description = "AMI ID currently used by the existing EC2 instance."
  type        = string
}

variable "ec2_instance_type" {
  description = "Instance type currently used by the existing EC2 instance."
  type        = string
}

variable "content" {
  description = "The content of the file to be created."
  type        = string
  default     = "Hello, World!"
}

# variable "webservers" {
#   description = "List of webserver names."
#   type        = list(string)
#   default     = ["web1", "web2", "web3"]
# }

variable "ec2_size" {
  description = "Size of the EC2 instance."
  type        = string
  default     = "t2.medium"
}