
output "security_group_id" {
  description = "Security group ID for the EC2 instance"
  value       = aws_security_group.ec2_sg.id
}

output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web.id
}

output "elastic_ip" {
  description = "Public Elastic IP address of the EC2 instance"
  value       = aws_eip.web.public_ip
}
