# modules/ccb-tce-cos/variables_fixed.tf

# ====================================================================
# L3: 固定参数 (Policy as Code - 建行合规红线)
# 注意：通常情况下，不应在 tfvars 中覆盖这些变量
# ====================================================================

variable "versioning_enable" {
  description = "[Fixed] 是否开启多版本 (默认关闭)"
  type        = bool
  default     = false
}
