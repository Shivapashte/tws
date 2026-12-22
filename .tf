provider "aws" {
  
    region = "eu-north-1"
    }

    resource "aws_instance" "pashte" {
      ami           = "ami-017a10509a07ac66d"
      instance_type = "t3.micro"
      key_name      = "b80"
      vpc_security_group_ids = [ "sg-0d619a990e0d05398" ]
    
    tags = {
        Name = "pashte"
      }
    }

