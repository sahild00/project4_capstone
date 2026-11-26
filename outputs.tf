output "iam_user_name" {
  description = "Terraform-created IAM username"
  value       = aws_iam_user.s3_reader.name
}

output "iam_user_arn" {
  description = "ARN of the Terraform-created IAM user"
  value       = aws_iam_user.s3_reader.arn
}

output "policy_name" {
  description = "Name of the custom S3 read-only policy"
  value       = aws_iam_policy.s3_readonly.name
}

output "policy_arn" {
  description = "ARN of the custom S3 read-only policy"
  value       = aws_iam_policy.s3_readonly.arn
}

output "attached_user" {
  description = "IAM user receiving the policy"
  value       = aws_iam_user_policy_attachment.s3_readonly_attachment.user
}