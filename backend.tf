terraform {
  backend "s3" {
    bucket         = "vtromel-tf-ec2-nginx-dev-tfstate"
    key            = "ec2-nginx/terraform.tfstate"
    region         = "us-east-2"
    dynamodb_table = "tf-ec2-nginx-dev-tf-lock"
    encrypt        = true
  }
}
