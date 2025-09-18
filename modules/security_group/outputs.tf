output "security_group_id" {
  value       = aws_security_group.main.id
  description = "ID of the security group"
}

output "security_group_name" {
  value       = aws_security_group.main.name
  description = "Name of the security group"
}

output "security_group_arn" {
  value       = aws_security_group.main.arn
  description = "ARN of the security group"
}
