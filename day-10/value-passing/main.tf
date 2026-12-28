module "dev" {
  source = "../module"

  bucket_name        = "my-s3-bucket-mehz25"
  bucket_acl         = "private"
  versioning_enabled = true
}