resource "aws_s3_bucket" "my-bucket" {
    bucket = "my-bucket-12-06-2026"
    tags = {
        Name = "my-bucket-12-06-2026"
    }
}