terraform {
  backend "s3" {
    bucket       = "shelflow-statefile"
    key          = "shelflow/terraform.tfstate"
    region       = "eu-north-1"
    use_lockfile = true
  }
}