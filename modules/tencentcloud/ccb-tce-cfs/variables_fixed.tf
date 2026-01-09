# modules/ccb-tce-cfs/variables_fixed.tf

# ====================================================================
# L3: 固定参数 (Policy as Code - 建行合规红线)
# 注意：通常情况下，不应在 tfvars 中覆盖这些变量
# ====================================================================

variable "storage_type" {
  description = "[Fixed] 文件系统存储类型 (标准型，TCE 常用)"
  type        = string
  default     = "SD"
}

variable "access_group_name" {
  description = "[Fixed] 权限组名称 (映射到 access_group_id)"
  type        = string
  default     = "PG-DEFAULT"
  # 注意：
  # 1. Schema 中 tencentcloud_cfs_file_system 资源需要 access_group_id (required)
  # 2. 变量使用 access_group_name 以便理解，通过数据源查询转换为 ID
  # 3. 默认值 "PG-DEFAULT" 是腾讯云常见的默认权限组名称
  # 4. 如果 TCE 环境使用不同的默认权限组，请调整此默认值
}
