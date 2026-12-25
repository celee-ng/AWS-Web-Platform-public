 backend "s3" {
    bucket       = "majesty-tfstate-929529202089"
    key          = "web/dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}