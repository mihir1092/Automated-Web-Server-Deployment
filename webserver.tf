resource "aws_instance" "web" {
    ami = "ami-08982f1c5bf93d976"
    key_name = aws_key_pair.my_key.key_name
    vpc_security_group_ids = [aws_security_group.allow_tls.id]
    instance_type = "t2.micro"
    
    tags ={
        Name = "web-server"
    }
}

output "web-server-public-ip" {
        value = aws_instance.web.public_ip
        description = "Public ip of the web-server"
}

