variable "dynamo_table_name"{
    type = string
    default = "dynamo-db-table"
    description = "This is name for the dynamo db table."
}

variable "ami_id" {
  type = string
  description = "ami id for EC2 (ubuntu)"
}