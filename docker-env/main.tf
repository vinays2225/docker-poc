resource "aws_instance" "main" {
  ami           = data.aws_ami.joindevops.id
  instance_type = "t3.micro"
  vpc_security_group_ids = [local.myip_sg_id]

    user_data = templatefile("${path.module}/docker.sh.tftpl", {
         partition_number = 4
         extra_disk_size  = 30
     })
    user_data_replace_on_change = true

  root_block_device {
    volume_size           = 50    # Size in GiB
    volume_type           = "gp3" # Recommended default
    delete_on_termination = true

    tags =  {
      Name        = "${var.project}-${var.environment}"
      Environment = var.environment
    }
  }


  tags = {
    Name        = "${var.project}-${var.environment}-docker"
    Environment = var.environment
  }
  
}

resource "terraform_data" "main" {

    triggers_replace = [
        aws_instance.main.id
    ]
    
    connection {
      host = aws_instance.main.public_ip
      user = "ec2-user"
      password = "DevOps321"
      port = 22
      type = "ssh"
    }
    
    provisioner "file" {
      source = "${path.module}/bootstrap.sh"
      destination = "/tmp/bootstrap.sh"
    }

    provisioner "remote-exec" {
      inline = [ 
        "chmod +x /tmp/bootstrap.sh",
        "sudo sh /tmp/bootstrap.sh"
       ]
    }
}


resource "aws_security_group" "main" {
  
  name        = "docker-instance-sg"
  description = "Allow traffic from my IP"
  vpc_id      = local.vpc_id

    egress {
        from_port        = 0
        to_port          = 0
        protocol         = "-1"
        cidr_blocks      = ["0.0.0.0/0"]
    }

  tags =  {
      Name        = "${var.project}-${var.environment}-docker-sg"
      Environment = var.environment
    }
}


resource "aws_vpc_security_group_ingress_rule" "my_ip" {
  security_group_id = local.myip_sg_id # destination, where you are creating the rule

  cidr_ipv4   = "${local.my_ip}/32" # source, where is traffic coming from
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

resource "aws_vpc_security_group_ingress_rule" "my_ip_80" {
  security_group_id = local.myip_sg_id # destination, where you are creating the rule

  cidr_ipv4   = "${local.my_ip}/32" # source, where is traffic coming from
  from_port   = 80
  ip_protocol = "tcp"
  to_port     = 80
}