resource "tencentcloud_route_table" "this" {
  # --- L1 (AI Controlled) ---
  vpc_id = var.vpc_id
  name   = var.route_table_name

  # --- L2 (AI Controlled with Defaults) ---
  tags = merge(
    var.tags,
    {
      "CreatedBy" = "CloudJi-Agentic-Infra"
      "Module"    = "ccb-tce-route-table"
    }
  )
}

resource "tencentcloud_route_entry" "legacy" {
  for_each = {
    for idx, entry in var.legacy_route_entries :
    "legacy-${idx}" => entry
  }

  cidr_block     = each.value.cidr_block
  next_hub       = each.value.next_hub
  next_type      = each.value.next_type
  route_table_id = tencentcloud_route_table.this.id
  vpc_id         = var.vpc_id
}

resource "tencentcloud_route_table_entry" "modern" {
  count = length(var.route_table_entries)

  route_table_id           = tencentcloud_route_table.this.id
  destination_cidr_block   = var.route_table_entries[count.index].destination_cidr_block
  next_hub                 = var.route_table_entries[count.index].next_hub
  next_type                = var.route_table_entries[count.index].next_type
  description              = var.route_table_entries[count.index].description != "" ? var.route_table_entries[count.index].description : null
}