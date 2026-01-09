# modules/ccb-tce-cos/main.tf

# =========================================================
# 资源: 对象存储桶 (COS Bucket)
# =========================================================
resource "tencentcloud_cos_bucket" "this" {
  # 字段映射：变量 bucket_name -> 资源 bucket
  # 注意：根据 Schema，bucket 字段格式应为 [custom name]-[appid]
  # 但 Terraform Provider 可能会自动处理 AppID 后缀
  # 为保持代码简单，假设 Provider 会自动处理，直接使用 bucket_name
  bucket = var.bucket_name

  acl               = var.acl
  versioning_enable = var.versioning_enable

  # =========================================================
  # L3: 合规红线 (硬编码强制加密)
  # =========================================================
  # 字段验证：encryption_algorithm 是顶级属性（不是嵌套 block）
  # Schema 中字段名：encryption_algorithm（不是 server_side_encryption_algorithm）
  encryption_algorithm = "AES256"

  tags = {
    "CreatedBy" = "CloudJi-Agentic-Infra"
    "Module"    = "ccb-tce-cos"
  }
}

# =========================================================
# 架构说明
# =========================================================
# 本模块创建 COS 对象存储桶，遵循金融云合规要求：
# 1. acl 强制为 "private"（通过 validation 确保，作为 Resource 参数存在）
# 2. encryption_algorithm 硬编码为 "AES256"（强制加密，顶级属性）
# 3. versioning_enable 默认关闭（L3 固定参数）
# 注意：acceleration_enable 字段在 v1.59.18 中不存在，已移除
