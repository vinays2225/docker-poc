terraform {
  required_providers{
    aws={
        source  = "hashicorp/aws"
        version = "6.70.0"
    }
  }

  backend "s3" {
    bucket = "tfvars-demo-dev"
    key    = "docker_poc.tfstate"
    region = "us-east-1"
    encrypt = true
    use_lockfile = true
  }

}

provider "aws" {
  region = "us-east-1"
}