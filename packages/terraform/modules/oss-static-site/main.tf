resource "alicloud_oss_bucket" "this" {
  bucket = var.bucket

  website {
    index_document = var.index_document
    error_document = var.error_document
  }

  tags = var.tags
}

# 2023 后新桶默认开启“阻止公共访问”，会使 public-read 失效（AccessDenied）。
resource "alicloud_oss_bucket_public_access_block" "this" {
  bucket              = alicloud_oss_bucket.this.bucket
  block_public_access = false
}

# ACL 必须等阻止公共访问关闭后再生效，否则同批创建时 ACL 会被静默留在 private。
resource "alicloud_oss_bucket_acl" "this" {
  bucket     = alicloud_oss_bucket.this.bucket
  acl        = "public-read"
  depends_on = [alicloud_oss_bucket_public_access_block.this]
}
