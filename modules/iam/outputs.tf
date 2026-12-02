output "instance_profile_name" {
  description = "IAM instance profile name"
  value       = aws_iam_instance_profile.ec2.name
}

output "role_arn" {
  description = "EC2 IAM role ARN"
  value       = aws_iam_role.ec2.arn
}