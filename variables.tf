variable "sentinel_alert_rule_threat_intelligences" {
  description = <<EOT
Map of sentinel_alert_rule_threat_intelligences, attributes below
Required:
    - alert_rule_template_guid
    - log_analytics_workspace_id
    - name
Optional:
    - enabled
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    alert_rule_template_guid   = string
    log_analytics_workspace_id = string
    name                       = string
    enabled                    = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_threat_intelligences : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_threat_intelligences : (
        can(regex("^(/[^/]+/[^/]+)+$", v.log_analytics_workspace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_threat_intelligences : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.alert_rule_template_guid))
      )
    ])
    error_message = "must be a valid UUID"
  }
}

