output "control_node_public_ip" {
    description = "This is the public ip for the ec2 control node"
    value = aws_instance.control-node.public_ip
}