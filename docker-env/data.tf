data "aws_ami" "joindevops" {
  most_recent = true

  owners = ["973714476881"]

  filter {
    name   = "name"
    values = ["Redhat-9-DevOps-Practice"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

}

data "http" "my_ip" {
  url = "https://icanhazip.com"
}

data "aws_vpc" "default" {
  default = true
}

# Reference the ID anywhere in your configuration
output "default_vpc_id" {
  value = data.aws_vpc.default.id
}

output "instance_public_ip" {
  value = resource.aws_instance.main.public_ip
}