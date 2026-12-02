resource "aws_iam_role" "ec2" {
  name = "guvi-project3-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Name    = "guvi-project3-ec2-role"
    Project = "GUVI-Project3"
  }
}

resource "aws_iam_policy" "s3_access" {
  name        = "guvi-project3-s3-access"
  description = "Restricted access to application S3 bucket"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:ListBucket"
        ]
        Resource = var.bucket_arn
      },
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject"
        ]
        Resource = "${var.bucket_arn}/*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "s3" {
  role       = aws_iam_role.ec2.name
  policy_arn = aws_iam_policy.s3_access.arn
}

resource "aws_iam_instance_profile" "ec2" {
  name = "guvi-project3-ec2-profile"
  role = aws_iam_role.ec2.name

  tags = {
    Project = "GUVI-Project3"
  }
}