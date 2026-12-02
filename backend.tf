terraform {
  backend "s3" {
    bucket       = "kream-tf-state-646519967512"
    key          = "kream-infra/terraform.tfstate"
    region       = "ap-northeast-2"
    encrypt      = true
    use_lockfile = true
  }
}
