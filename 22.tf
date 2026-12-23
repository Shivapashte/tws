provider "aws" {
  region = "eu-north-1"
   
}

variable "ami_id" {
  description = "ec2 ami id"
type        = string

}

variable "instance_type" {
  description = "ec2 instance type"
  type        = string
  default     = "t3.micro"
}

resource "aws_instance" "22" {
  ami           = var.ami_id
  instance_type = var.instance_type
}