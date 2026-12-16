variable "oracle_gi_versions_lookup" {
  description = <<EOT
Map of oracle_gi_versions_lookup, attributes below
Required:
    - location
Optional:
    - shape
    - zone
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    location = string
    shape    = optional(string)
    zone     = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.oracle_gi_versions_lookup : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_gi_versions_lookup : (
        v.shape == null || (contains(["ExaDbXS", "Exadata.X9M", "Exadata.X11M"], v.shape))
      )
    ])
    error_message = "must be one of: \"ExaDbXS\", \"Exadata.X9M\", \"Exadata.X11M\""
  }
}

