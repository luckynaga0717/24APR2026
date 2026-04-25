# Terraform Output Values
/* Concepts Covered
1. For Loop with List
2. For Loop with Map
3. For Loop with Map Advanced
4. Legacy Splat Operator (latest) - Returns List
5. Latest Generalized Splat Operator - Returns the List
*/

// EC2 Instance Public IP
output "for_output_list" {
  description = "For loop with list"
  value = [for instance in aws_instance.myec2vm : instance.public_dns]
}

# EC2 Instance Public DNS
output "for_output_map1" {
  description = "for loop with map"
  value = {for instance in aws_instance.myec2vm : instance.public_dns => instance.public_ip}
}

# outptut legacy splat operator - Returns List
/*output "legacy_splat_instance_publicdns" {
  description = "legacy splat operator"
  value       = aws_instance.myec2vm.*.public_dns
}
*/

# output latest generalized splat operator - Returns List
output "generalized_latest_splat_instance_publicdns" {
  description = "generalized latest splat operator"
  value       = aws_instance.myec2vm[*].public_dns
}

