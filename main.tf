resource "aws_instance" "control-node" {
    ami = "ami-08982f1c5bf93d976"
    instance_type = "t2.micro"
    vpc_security_group_ids = [aws_security_group.allow_tls.id]
    key_name = aws_key_pair.my_key.key_name  
    

    tags = {
      name = "Ansible control node ec2"
    }
  
}

resource "aws_security_group" "allow_tls" {
    name = "Terraform-Firewall-21092025"
    description = "SG is created by Terraform"
}

resource "aws_vpc_security_group_ingress_rule" "sg-ingress-ssh" {
    security_group_id = aws_security_group.allow_tls.id
    cidr_ipv4 = "0.0.0.0/0"
    from_port = 22
    ip_protocol = "tcp"
    to_port = 22
}

resource "aws_vpc_security_group_ingress_rule" "sg-ingress-http" {
    security_group_id = aws_security_group.allow_tls.id
    cidr_ipv4 = "0.0.0.0/0"
    from_port = 80
    ip_protocol = "tcp"
    to_port = 80
}

resource "aws_vpc_security_group_ingress_rule" "sg-ingress" {
    security_group_id = aws_security_group.allow_tls.id
    cidr_ipv4 = "0.0.0.0/0"
    from_port = 443
    ip_protocol = "tcp"
    to_port = 443
}

resource "aws_vpc_security_group_egress_rule" "sg-egress" {
    security_group_id = aws_security_group.allow_tls.id
    cidr_ipv4 = "0.0.0.0/0"
    ip_protocol = "-1"
}

