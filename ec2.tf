# key pair
resource "aws_key_pair" "terra_key" {
    key_name = "terra_key"
    public_key = file("terra-key.pub")
  
}

# vpc - default vpc
resource "aws_default_vpc" "default_vpc"{

}

# security group
resource "aws_security_group" "security_group" {
    name = "allow ports"
    description = "this security group is  to open Ports for EC2 instance"
    vpc_id = aws_default_vpc.default_vpc.id

    ingress {
        description = "This is for SSH"
        from_port = 22
        to_port = 22
        protocol = "tcp" 
        cidr_blocks = [ "0.0.0.0/0" ]
    }

    egress {
        description = "This is for outgoing internet"
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = [ "0.0.0.0/0" ]
    }
}

# EC2 instance
resource "aws_instance" "my-instance" {
  ami = var.ami_id
  instance_type = "t3.micro"
  key_name = aws_key_pair.terra_key.key_name
  security_groups = [aws_security_group.security_group.name]
  tags = {
    Name = "terra-automate-instance"
  }
}





















