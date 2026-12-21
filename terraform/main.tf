terraform {
  required_providers {
    #   # local = {
    #   #   source  = "hashicorp/local"
    #   #   version = "1.4.0"
    # }
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket = "suryatestbucketdevops" #bucket name should be unique across all AWS users
    key    = "terraform.tfstate"     #path to the state file inside the bucket
    region = "us-west-2"             #only required if the bucket is not in the default region
  }
}





data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "example" {
  bucket = "surya-tf-test-bucket-${data.aws_caller_identity.current.account_id}"

  tags = {
    Name        = "MyBucket"
    Environment = "Dev"
  }
}




provider "aws" {
  #configuration options
  access_key = local.access_key
  secret_key = local.secret_key
  region     = local.region
}

locals{
content    = "Hello, World!"
access_key = "AKIASNFYLHUHSXBPCNNQ"
secret_key = "y02WBT9slAbWDXgSzvkLWMLS5rJvVO4XH1LturuL"
region     = "us-west-2"
}

resource "aws_instance" "example" {
  ami           = "ami-0ce32a2be76e12a33" # Amazon Linux 2 AMI (HVM), SSD Volume Type
  instance_type = "t3.micro"
}
# provider "azurerm" {

# }


# resource "local_file" "pet" {
#     filename = "/terraform/pet.txt"
#     content  = "We have a pet!"
# }

# # Create an AMI that will start a machine whose root device is backed by
# # an EBS volume populated from a snapshot. We assume that such a snapshot
# # already exists with the id "snap-xxxxxxxx".
# resource "aws_ami" "example" {
#   name                = "terraform-example"
#   virtualization_type = "hvm"
#   root_device_name    = "/dev/xvda"
#   imds_support        = "v2.0" # Enforce usage of IMDSv2. You can safely remove this line if your application explicitly doesn't support it.
#   ebs_block_device {
#     device_name = "/dev/xvda"
#     snapshot_id = "snap-xxxxxxxx"
#     volume_size = 8
#   }
# }

# # resource "aws_ebs_volume" "example" {
# #   availability_zone = "us-west-2a"
# #   size              = 40

# #   tags = {
# #     Name = "HelloWorld"
# #   }
# # }

# terraform {
#   required_providers {
#     local = {
#       source  = "hashicorp/local"
#       version = "1.4.0"
#     }
#   }
# }



# resource "local_file" "pet" {
#     filename = "C:/Users/masurya/OneDrive - Deloitte (O365D)/Desktop/pet.txt"
#     content  = var.content
#     file_permission = "0644"
# }

# resource "local_file" "test" {
#     filename = "C:/Users/masurya/OneDrive - Deloitte (O365D)/Desktop/test.txt"
#     content  = local_file.pet.content
# }

