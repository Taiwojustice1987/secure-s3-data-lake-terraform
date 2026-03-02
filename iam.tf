data "aws_iam_policy_document" "assume_role_policy" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "AWS"
      identifiers = [var.allowed_principal_arn]
    }
  }
}

resource "aws_iam_role" "app_s3_role" {
  name               = "${var.app_name}-${var.env}-s3-role"
  assume_role_policy = data.aws_iam_policy_document.assume_role_policy.json
  tags               = local.common_tags
}

data "aws_iam_policy_document" "app_s3_policy" {
  statement {
    sid       = "ListBucket"
    effect    = "Allow"
    actions   = ["s3:ListBucket"]
    resources = [aws_s3_bucket.data_bucket.arn]
  }

  statement {
    sid    = "ReadWriteObjects"
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject"
    ]
    resources = ["${aws_s3_bucket.data_bucket.arn}/*"]
  }

  statement {
    sid    = "UseKmsForS3"
    effect = "Allow"
    actions = [
      "kms:Encrypt",
      "kms:Decrypt",
      "kms:ReEncrypt*",
      "kms:GenerateDataKey*",
      "kms:DescribeKey"
    ]
    resources = [aws_kms_key.s3_data_key.arn]
  }
}

resource "aws_iam_policy" "app_s3_policy" {
  name   = "${var.app_name}-${var.env}-s3-policy"
  policy = data.aws_iam_policy_document.app_s3_policy.json
  tags   = local.common_tags
}

resource "aws_iam_role_policy_attachment" "attach_app_s3_policy" {
  role       = aws_iam_role.app_s3_role.name
  policy_arn = aws_iam_policy.app_s3_policy.arn
}