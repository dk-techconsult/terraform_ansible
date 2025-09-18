output "instance_id" {
  value       = aws_instance.main.id
  description = "ID of the EC2 instance"
}

output "public_ip" {
  value       = aws_instance.main.public_ip
  description = "Public IP address of the EC2 instance"
}

output "private_ip" {
  value       = aws_instance.main.private_ip
  description = "Private IP address of the EC2 instance"
}

output "public_dns" {
  value       = aws_instance.main.public_dns
  description = "Public DNS name of the EC2 instance"
}

output "instance_state" {
  value       = aws_instance.main.instance_state
  description = "State of the EC2 instance"
}

output "availability_zone" {
  value       = aws_instance.main.availability_zone
  description = "Availability zone of the EC2 instance"
}
