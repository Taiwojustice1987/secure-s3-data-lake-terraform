output "data_bucket_name" {
  value = aws_s3_bucket.data_bucket.bucket
}

output "log_bucket_name" {
  value = aws_s3_bucket.log_bucket.bucket
}

output "cloudtrail_name" {
  value = aws_cloudtrail.s3_data_trail.name
}

output "app_role_arn" {
  value = aws_iam_role.app_s3_role.arn
}

output "kms_key_arn" {
  value = aws_kms_key.s3_data_key.arn
}