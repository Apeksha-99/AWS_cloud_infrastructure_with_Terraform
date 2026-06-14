resource "aws_dynamodb_table" "dynamo_db_table" {
    name = "${var.my_env}-my-dynamo-db-table"
    billing_mode = "PAY_PER_REQUEST"
    hash_key = "id"
    attribute {
      name = "id"
      type = "S"
    }
}