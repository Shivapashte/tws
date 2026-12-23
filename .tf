provider "aws" {
  
    region = "eu-north-1"
    }

    resource "aws_instance" "pashte" {
      ami           = "ami-017a10509a07ac66d"
      instance_type = "t3.micro"
      key_name      = "b80"
      vpc_security_group_ids = [aws_security_group.pashte_sg.id]  
     user_data = base64encode(<<-EOF
        #!/bin/bash 
        apt update -y
        apt install apache2 -y
        echo "<h1>Welcome to Pashte</h1>" > /var/www/html/index.html
        systemctl start apache2
        systemctl enable apache2
      EOF
      
      )  
    tags = {
        Name = "pashte"
      }
    }

resource "aws_security_group" "pashte_sg" {
  name        = "pashte_sg"
  vpc_id      = "vpc-09436c1110e762b2a"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]

  } 

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] 

  }

    engress {
    from_port   = 0   
    to_port     = 0 
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]

  } 

} 