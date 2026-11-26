variable "iam_user_name" {
  description = "Name of the IAM user created by Terraform"
  type        = string
  default     = "sahil-s3-readonly-user"
}

variable "policy_name" {
  description = "Name of the S3 read-only IAM policy"
  type        = string
  default     = "sahil-s3-readonly-policy"
}

variable "s3_read_policy" {
  description = "IAM policy document granting read-only access to Amazon S3"
  type        = string

  default = <<-POLICY
  {
    "Version": "2012-10-17",
    "Statement": [
      {
        "Sid": "ListAllBuckets",
        "Effect": "Allow",
        "Action": [
          "s3:ListAllMyBuckets",
          "s3:GetBucketLocation"
        ],
        "Resource": "*"
      },
      {
        "Sid": "ReadS3BucketsAndObjects",
        "Effect": "Allow",
        "Action": [
          "s3:ListBucket",
          "s3:GetBucketLocation",
          "s3:GetObject",
          "s3:GetObjectVersion"
        ],
        "Resource": [
          "arn:aws:s3:::*",
          "arn:aws:s3:::*/*"
        ]
      }
    ]
  }
  POLICY
}