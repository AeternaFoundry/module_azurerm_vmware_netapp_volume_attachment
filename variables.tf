variable "vmware_netapp_volume_attachments" {
  description = <<EOT
Map of vmware_netapp_volume_attachments, attributes below
Required:
    - name
    - netapp_volume_id
    - vmware_cluster_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    name              = string
    netapp_volume_id  = string
    vmware_cluster_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.vmware_netapp_volume_attachments : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.vmware_netapp_volume_attachments : (
        length(v.netapp_volume_id) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

