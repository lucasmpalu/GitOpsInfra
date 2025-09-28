provider "aws" {
  region = "us-east-1"
}

variable "project_name" {
  description = "Nombre del proyecto"
  type        = string
  default     = "tasy-emr"
}

variable "environment" {
  description = "Entorno para el bucket y DynamoDB"
  type        = string
  default     = "prod"
}

# Bucket S3 para el state remoto
resource "aws_s3_bucket" "tf_state" {
  bucket = "${var.project_name}-${var.environment}-tfstate"

  tags = {
    Name        = "${var.project_name}-${var.environment}-tfstate"
    Environment = var.environment
  }
}

# Habilitar versionado en el bucket (opcional pero recomendado)
resource "aws_s3_bucket_versioning" "tf_state_versioning" {
  bucket = aws_s3_bucket.tf_state.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Tabla DynamoDB para lockeo del state
resource "aws_dynamodb_table" "tf_locks" {
  name         = "${var.project_name}-${var.environment}-tf-locks"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name        = "${var.project_name}-${var.environment}-tf-locks"
    Environment = var.environment
  }
}
