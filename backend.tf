terraform {
  backend "gcs" {
    bucket  = "terraform-state-trek-486219"
    prefix  = "terraform/state"
  }
}
