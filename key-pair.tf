# keypair.tf
resource "aws_key_pair" "my_key" {
  key_name   = "my-key"                  # Name of the key in AWS
  public_key = file("~/.ssh/my-key.pub") # Path to your generated public key
}
