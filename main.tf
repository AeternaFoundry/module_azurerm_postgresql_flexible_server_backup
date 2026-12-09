resource "azurerm_postgresql_flexible_server_backup" "postgresql_flexible_server_backups" {
  for_each = var.postgresql_flexible_server_backups

  name      = each.value.name
  server_id = each.value.server_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}

