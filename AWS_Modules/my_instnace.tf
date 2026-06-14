resource "aws_instance" "my-instance" {
  ami = var.ami_id
  instance_type = var.instance_type
  count = var.instance_Count
  tags = {
    Name = "${var.my_env}terra-automate-instance"
  }
}