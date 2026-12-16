variable "data_factory_credential_service_principals" {
  description = <<EOT
Map of data_factory_credential_service_principals, attributes below
Required:
    - data_factory_id
    - name
    - service_principal_id
    - tenant_id
Optional:
    - annotations
    - description
    - service_principal_key (block):
        - linked_service_name (required)
        - secret_name (required)
        - secret_version (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    data_factory_id      = string
    name                 = string
    service_principal_id = string
    tenant_id            = string
    annotations          = optional(list(string))
    description          = optional(string)
    service_principal_key = optional(object({
      linked_service_name = string
      secret_name         = string
      secret_version      = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_factory_credential_service_principals : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_credential_service_principals : (
        can(regex("^(/[^/]+/[^/]+)+$", v.data_factory_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_credential_service_principals : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.tenant_id))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_credential_service_principals : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.service_principal_id))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_credential_service_principals : (
        v.service_principal_key == null || (length(v.service_principal_key.linked_service_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_credential_service_principals : (
        v.service_principal_key == null || (length(v.service_principal_key.secret_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_credential_service_principals : (
        v.service_principal_key == null || (v.service_principal_key.secret_version == null || (length(v.service_principal_key.secret_version) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_credential_service_principals : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

