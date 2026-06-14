module "dev-app" {
  source = "./AWS_Modules"
  my_env = "dev"
  instance_type = "t3.small"
  ami_id = "ami-091138d0f0d41ff90"
  instance_Count = 1
}

module "stage-app" {
  source = "./AWS_Modules"
  my_env = "stage"
  instance_type = "t3.micro"
  ami_id = "ami-091138d0f0d41ff90"
  instance_Count = 1
}

module "prod-app" {
  source = "./AWS_Modules"
  my_env = "prod"
  instance_type = "t3.micro"
  ami_id = "ami-091138d0f0d41ff90"
  instance_Count = 2
}