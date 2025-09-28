resource "aws_s3_bucket" "tf_state" {
  bucket = "${var.project_name}-${var.environment}-tfstate"

  tags = {
    Name        = "${var.project_name}-${var.environment}-tfstate"
    Environment = var.environment
  }
}

resource "aws_dynamodb_table" "tf_locks" {
  name         = "${var.project_name}-${var.environment}-tf-locks"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}
