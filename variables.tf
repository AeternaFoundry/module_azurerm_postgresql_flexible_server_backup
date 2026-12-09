variable "postgresql_flexible_server_backups" {
  description = <<EOT
Map of postgresql_flexible_server_backups, attributes below
Required:
    - name
    - server_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    name      = string
    server_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.postgresql_flexible_server_backups : (
        can(regex("^[-\\w\\._]+$", v.name))
      )
    ])
    error_message = "is not a valid backup name"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

