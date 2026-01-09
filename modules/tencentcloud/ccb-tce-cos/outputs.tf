# modules/ccb-tce-cos/outputs.tf

output "bucket_url" {
  description = "存储桶的访问域名 (用于对象访问、API 调用等)"
  value       = tencentcloud_cos_bucket.this.cos_bucket_url
}
