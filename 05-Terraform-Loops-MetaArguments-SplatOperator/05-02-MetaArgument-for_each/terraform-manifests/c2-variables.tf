# Input Variables
# AWS Region
variable "aws_region" {
  description = "Region in which AWS Resources to be created"
  type = string
  default = "ap-south-1"
}

# AWS EC2 Instance Type
variable "instance_type" {
  description = "EC2 Instnace Type"
  type = string
  default = "t3.micro"
}

# AWS EC2 Instance Key Pair
variable "instance_keypair" {
  description = "AWS EC2 Key Pair that need to be associated with EC2 Instance"
  type = string
  default = "mumbai"
}

# AWS EC2 Instance Type - List Variable
variable "instance_type_list" {
  description = "List of EC2 Instance Types"
  type = list(string)
  default = ["t3.micro", "t3.small", "c7i-flex.large"]
}

# AWS EC2 Instance Type - Map Variable
variable "instance_type_map" {
  description = "Map of EC2 Instance Types"
  type = map(string)
  default = {
    "dev" = "t3.micro"
    "qa" = "t3.small"
    "prod" = "c7i-flex.large"
  }
}

