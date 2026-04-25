# Terraform Output Values

// EC2 Instance Public IP with TOSET
output "instance_publicip" {
  description = "EC2 instance public ip"
    value = toset([for instance in aws_instance.myec2vm : instance.public_ip])
}

# EC2 Instance Public DNS with TOSET
output "instance_publicdns" {
  description = "EC2 instance public dns"
    value = toset([for instance in aws_instance.myec2vm : instance.public_dns]) 
}

# EC@ Instance public dns with TOMAP
output "instance_publicdns2" {
  description = "EC2 instance public dns in map format"
    value = tomap({for az, instance in aws_instance.myec2vm : az => instance.public_dns}) 
}


/*
# Additional Important Note about OUTPUTS when for_each used
1. The [*] and .* operators are intended for use with lists only. 
2. Because this resource uses for_each rather than count, 
its value in other expressions is a toset or a map, not a list.
3. With that said, we can use Function "toset" and loop with "for" 
to get the output for a list
4. For maps, we can directly use for loop to get the output and if we 
want to handle type conversion we can use "tomap" function too 
*/
