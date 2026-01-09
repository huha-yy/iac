# modules/ccb-tce-cfs/main.tf

# =========================================================
# 数据源：获取权限组 ID (根据权限组名称)
# =========================================================
data "tencentcloud_cfs_access_groups" "default" {
  name = var.access_group_name
}

# =========================================================
# 资源: 文件系统 (CFS File System)
# =========================================================
resource "tencentcloud_cfs_file_system" "this" {
  vpc_id            = var.vpc_id
  subnet_id         = var.subnet_id
  availability_zone = var.availability_zone
  name              = var.name
  protocol          = var.protocol
  storage_type      = var.storage_type
  # 字段映射：变量 access_group_name -> 资源 access_group_id
  # 通过数据源查询权限组 ID
  access_group_id = data.tencentcloud_cfs_access_groups.default.access_group_list[0].access_group_id

  tags = {
    "CreatedBy" = "CloudJi-Agentic-Infra"
    "Module"    = "ccb-tce-cfs"
  }
}

# =========================================================
# 架构说明
# =========================================================
# 本模块创建 CFS 文件系统，支持 NFS 和 CIFS 协议。
# 注意：availability_zone 是必填项 (required)，必须与子网所在可用区一致。
