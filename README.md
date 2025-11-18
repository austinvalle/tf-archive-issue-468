## Context

This repo is just showing an attempt to re-create an issue from the `terraform-provider-archive` repo:
- https://github.com/hashicorp/terraform-provider-archive/issues/468

### Re-creation steps
1. Download Terraform `v1.5.7`
2. Clone this repo
3. Setup Google cloud authentation locally, I've been using my own workstation, so I [use the `gcloud` CLI](https://registry.terraform.io/providers/hashicorp/google/latest/docs/guides/provider_reference#authentication)
4. Create a google cloud storage bucket (I left it out of this Terraform configuration because I want it to be as close to the given example as possible)
5. Update the bucket name in `main.tf`, mine is `av_test_tf_bucket`
6. Run `terraform apply`

Current output is a successful apply, so there must be something missing in my re-creation:
```bash
 $ terraform apply

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # module.automation["Sandbox"].archive_file.function_zip will be created
  + resource "archive_file" "function_zip" {
      + id                  = (known after apply)
      + output_base64sha256 = (known after apply)
      + output_base64sha512 = (known after apply)
      + output_md5          = (known after apply)
      + output_path         = "./example_func.zip"
      + output_sha          = (known after apply)
      + output_sha256       = (known after apply)
      + output_sha512       = (known after apply)
      + output_size         = (known after apply)
      + source_dir          = "./example_func"
      + type                = "zip"
    }

  # module.automation["Sandbox"].google_storage_bucket_object.function_obj will be created
  + resource "google_storage_bucket_object" "function_obj" {
      + bucket         = "av_test_tf_bucket"
      + content        = (sensitive value)
      + content_type   = (known after apply)
      + crc32c         = (known after apply)
      + detect_md5hash = "different hash"
      + generation     = (known after apply)
      + id             = (known after apply)
      + kms_key_name   = (known after apply)
      + md5hash        = (known after apply)
      + md5hexhash     = (known after apply)
      + media_link     = (known after apply)
      + name           = "./example_func.zip"
      + output_name    = (known after apply)
      + self_link      = (known after apply)
      + source         = "./example_func.zip"
      + storage_class  = (known after apply)
    }

Plan: 2 to add, 0 to change, 0 to destroy.

Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes

module.automation["Sandbox"].archive_file.function_zip: Creating...
module.automation["Sandbox"].archive_file.function_zip: Creation complete after 0s [id=e38f29f34b30f4d5762df6dc8fd9f002f3f800dc]
module.automation["Sandbox"].google_storage_bucket_object.function_obj: Creating...
module.automation["Sandbox"].google_storage_bucket_object.function_obj: Creation complete after 0s [id=av_test_tf_bucket-./example_func.zip]

Apply complete! Resources: 2 added, 0 changed, 0 destroyed.
```

### Current Modifications from original example
- The given configuration example in the issue was snippet from a module + root configuration, so I created a local module called `cloud_function_automation`
- I'm not sure the contents of the cloud function being archived are relevant, so `./example_func` is empty at the moment.
- I'm running this on my local machine, not Gitlab, so I changed the `source_dir` to be relative to this repo.
