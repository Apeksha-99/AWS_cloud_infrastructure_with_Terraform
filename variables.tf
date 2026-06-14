variable "dynamo_table_name"{
    type = string
    default = "dynamo-db-table"
    description = "This is name for the dynamo db table."
}

variable "ami_id" {
  default = "ami-091138d0f0d41ff90"
  type = string
  description = "ami id for EC2 (ubuntu)"
}