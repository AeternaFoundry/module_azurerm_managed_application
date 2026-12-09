variable "managed_applications" {
  description = <<EOT
Map of managed_applications, attributes below
Required:
    - kind
    - location
    - managed_resource_group_name
    - name
    - resource_group_name
Optional:
    - application_definition_id
    - parameter_values
    - tags
    - identity (block):
        - identity_ids (optional)
        - type (required)
    - plan (block):
        - name (required)
        - product (required)
        - promotion_code (optional)
        - publisher (required)
        - version (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    kind                        = string
    location                    = string
    managed_resource_group_name = string
    name                        = string
    resource_group_name         = string
    application_definition_id   = optional(string)
    parameter_values            = optional(string)
    tags                        = optional(map(string))
    identity = optional(object({
      identity_ids = optional(set(string))
      type         = string
    }))
    plan = optional(object({
      name           = string
      product        = string
      promotion_code = optional(string)
      publisher      = string
      version        = string
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
}

