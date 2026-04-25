# Resource: EC2 Instance
resource "aws_instance" "myec2vm" {
  ami = "ami-0aa31b568c1e8d622"
  instance_type = "t3.micro"
  user_data = file("${path.module}/app1-install.sh")
  tags = {
    "Name" = "EC2 Demo"
  }
}