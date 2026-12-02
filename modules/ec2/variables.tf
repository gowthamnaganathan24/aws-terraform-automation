
variable "vpc_id" {
  description = "VPC ID where EC2 resources will be deployed"
  type        = string
}

variable "subnet_id" {
  description = "Public subnet ID for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}
variable "iam_instance_profile" {
  description = "IAM instance profile for EC2"
  type        = string
}