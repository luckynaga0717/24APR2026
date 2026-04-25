# Get latest AMI ID for Amazon Linux2 OS
data "aws_ami" "amzlinux2" {
  most_recent      = true
  owners           = ["amazon"]
  filter {
    name   = "name"
#    values = ["al2023-ami-2023.9.20251117.1-kernel-6.1-x86_64"]  Amazon Linux 2023 AMI 2023.11.20260413.0 x86_64
    values = ["al2023-ami-2023.11.20260413.0-kernel-6.1-x86_64"]  # Amazon Linux 2023 AMI 2023.11.20260413.0 x86_64
  }
  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}