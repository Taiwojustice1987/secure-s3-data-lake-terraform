resource "aws_kms_key" "s3_data_key" {
  description             = "KMS key for encrypting S3 objects in ${var.data_bucket_name}"
  deletion_window_in_days = 30
  enable_key_rotation     = true
  tags                    = local.common_tags
}

resource "aws_kms_alias" "s3_data_key_alias" {
  name          = "alias/${var.app_name}-${var.env}-s3-data"
  target_key_id = aws_kms_key.s3_data_key.key_id
}