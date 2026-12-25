resource "aws_security_group" "private_app" {
  name = "private-app"

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/24"]
  }
}

resource "aws_s3_bucket_acl" "private_bucket" {
  bucket = "internal-artifacts"
  acl    = "private"
}

resource "aws_db_instance" "encrypted_db" {
  identifier        = "app-db"
  storage_encrypted = true
}
