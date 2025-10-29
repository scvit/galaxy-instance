provider "aws" {
    region = "ap-northeast-2"
}

variable "instance_type" {}

variable "key_name" {}

variable "tag_name" {}



resource "aws_instance" "server" {

    instance_type = var.instance_type
    ami =  "ami-02c956980e9e063e5" 
    key_name = var.key_name

    tags = {
        Name = var.tag_name 
    }

}
