resource "aws_s3_bucket" "tf_state" {
  bucket = "${var.project_name}-${var.environment}-tfstate"

  tags = {
    Name = "${local.name_prefix}-tfstate"
  }
}

resource "aws_s3_bucket_versioning" "tf_state" {
  bucket = aws_s3_bucket.tf_state.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "tf_state" {
  bucket = aws_s3_bucket.tf_state.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_dynamodb_table" "tf_lock" {
  name         = "${var.project_name}-${var.environment}-tf-lock"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name = "${local.name_prefix}-tf-lock"
  }
}

terraform {
  backend "s3" {
    bucket         = "vtromel-ec2-nginx-dev-tfstate"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "vtromel-ec2-nginx-dev-tf-lock"
    encrypt        = true
  }
}
