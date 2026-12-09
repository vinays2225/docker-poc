locals {
    myip_sg_id=aws_security_group.main.id
    my_ip = chomp(data.http.my_ip.response_body)
    vpc_id = data.aws_vpc.default.id
}