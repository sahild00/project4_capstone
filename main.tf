resource "aws_iam_user" "s3_reader" {
  name          = var.iam_user_name
  path          = "/terraform-project/"
  force_destroy = true

  tags = {
    Name       = var.iam_user_name
    Project    = "Capstone-Project-4"
    ManagedBy  = "Terraform"
    Permission = "S3-ReadOnly"
  }
}

resource "aws_iam_policy" "s3_readonly" {
  name        = var.policy_name
  path        = "/terraform-project/"
  description = "Read-only access to Amazon S3 for Project 4"

  policy = var.s3_read_policy

  tags = {
    Name      = var.policy_name
    Project   = "Capstone-Project-4"
    ManagedBy = "Terraform"
  }
}

resource "aws_iam_user_policy_attachment" "s3_readonly_attachment" {
  user       = aws_iam_user.s3_reader.name
  policy_arn = aws_iam_policy.s3_readonly.arn
}