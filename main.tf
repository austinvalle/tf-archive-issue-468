terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "7.5.0"
    }
    archive = {
      source  = "hashicorp/archive"
      version = "2.7.1"
    }
  }
}

locals {
  envs = ["Sandbox"]
}

module "automation" {
  for_each        = toset(local.envs)
  source          = "./cloud_function_automation"
  function_name   = "example_func"
  function_bucket = "av_test_tf_bucket"
}
