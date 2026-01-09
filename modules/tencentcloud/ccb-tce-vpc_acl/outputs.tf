# modules/ccb-tce-vpc-acl/outputs.tf

output "id" {
  description = "网络 ACL ID (用于子网关联等)"
  value       = tencentcloud_vpc_acl.this.id
}

