resource "aws_instance" "existing" {
  ami           = var.ec2_ami_id
  instance_type = var.ec2_instance_type
  
  tags = {
    Name = "surya-test-vm"
  }
  lifecycle {
    prevent_destroy = false
  }
}
