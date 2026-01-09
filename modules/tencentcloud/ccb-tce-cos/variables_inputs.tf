# modules/ccb-tce-cos/variables_inputs.tf

# ====================================================================
# L1: 核心参数 (AI 必填，决定拓扑关系)
# ====================================================================

variable "bucket_name" {
  description = "存储桶名称 (通常不含 AppID，Provider 会自动处理 AppID 后缀)"
  type        = string
  # 注意：根据 Schema，bucket 格式应为 [custom name]-[appid]
  # 但 Terraform Provider 可能会自动追加 AppID，因此只需提供自定义名称
}

# ====================================================================
# L2: 约束参数 (有默认值，强校验)
# ====================================================================

variable "acl" {
  description = "存储桶访问控制列表 (金融云合规要求必须私有)"
  type        = string
  default     = "private"

  validation {
    condition     = var.acl == "private"
    error_message = "Err: 金融云合规要求对象存储必须私有，acl 必须严格等于 'private'。"
  }
}
