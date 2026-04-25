#Availabilty Zone Data sourace
data "aws_availability_zones" "my_azones" {
  filter {
    name = "opt-in-status"
    values = ["opt-in-not-required"] 
  }
}


# EC2 Instance
resource "aws_instance" "myec2vm" {
  ami = data.aws_ami.amzlinux2.id
  #instance_type = var.instance_type
  instance_type = var.instance_type_list[0]   # Using For Loop with Lists
  #instance_type = var.instance_type_map["prod"]  # Using For Loop with Maps

  user_data = file("${path.module}/app1-install.sh")
  key_name = var.instance_keypair
  vpc_security_group_ids = [ aws_security_group.vpc-ssh.id, aws_security_group.vpc-web.id   ]
 
 # create ec2 instances in different availability zones using for_each
 for_each = toset(data.aws_availability_zones.my_azones.names)  # Using Meta Argument - for_each
 availability_zone = each.key  # you can also use each.value because for list items each.key = each.value
#  count = 2  # Using Meta Argument - Count

  tags = {
    "Name" = "for_each-Demo-${each.value}"
}
}