resource "aws_s3_bucket" "my-bucket" {
    bucket = "${var.my_env}my-bucket-12-06-2026"
    tags = {
        Name = "${var.my_env}my-bucket-12-06-2026"
    }
}