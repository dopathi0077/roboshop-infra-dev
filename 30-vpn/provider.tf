terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "5.98.0"
    }
  }

  backend "s3" {
    bucket = "varundopathi-remote-state-dev"
    key    = "roboshop-openvpn-dev"
    region = "us-east-1"
    # dynamodb_table = "varundopathi-remote-state"
    encrypt = true
    use_lockfile = true
  }
}

provider "aws" {
 region = "us-east-1"
}

