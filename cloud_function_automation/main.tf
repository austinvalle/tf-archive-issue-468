variable "function_name" {
  description = "The name also need to correspond to a folder with the scripts for the function."
  type        = string
}
variable "function_bucket" {
  description = "The bucket where the functions should be stored in gcp."
  type        = string
}
# Create a zip file from function folder
resource "archive_file" "function_zip" {
  type = "zip"
  # The folder/files source are located in the gitlab job workdir
  #   terraform root is in <gitlab job workdir>/.terraform/modules/<module_name>/
  #
  # NOTE: this has been changed from the original example, but I'm not sure it matters much
  source_dir  = "${path.root}/${var.function_name}"
  output_path = "${path.root}/${var.function_name}.zip"
}
# Upload zip file to given functions bucket
resource "google_storage_bucket_object" "function_obj" {
  name   = "${path.root}/${var.function_name}.zip"
  bucket = var.function_bucket
  source = resource.archive_file.function_zip.output_path
}
