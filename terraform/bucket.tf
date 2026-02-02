terraform {
 backend "s3" {
    endpoint   = "storage.yandexcloud.net"
    bucket     = "terraform-state-std-006-12"
    region     = "ru-central1"
    key        = "terraform.tfstate"

    skip_region_validation      = true
    skip_credentials_validation = true
    }
}