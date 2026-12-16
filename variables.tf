variable "api_management_authorization_servers" {
  description = <<EOT
Map of api_management_authorization_servers, attributes below
Required:
    - api_management_name
    - authorization_endpoint
    - authorization_methods
    - client_id
    - client_registration_endpoint
    - display_name
    - grant_types
    - name
    - resource_group_name
Optional:
    - bearer_token_sending_methods
    - client_authentication_method
    - client_secret
    - client_secret_key_vault_id (with client_secret_key_vault_secret_name, reads client_secret from Key Vault instead)
    - client_secret_key_vault_secret_name (with client_secret_key_vault_id, reads client_secret from Key Vault instead)
    - default_scope
    - description
    - resource_owner_password
    - resource_owner_password_key_vault_id (with resource_owner_password_key_vault_secret_name, reads resource_owner_password from Key Vault instead)
    - resource_owner_password_key_vault_secret_name (with resource_owner_password_key_vault_id, reads resource_owner_password from Key Vault instead)
    - resource_owner_username
    - support_state
    - token_endpoint
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
    - token_body_parameter (block):
        - name (required)
        - value (required)
EOT

  type = map(object({
    api_management_name                           = string
    authorization_endpoint                        = string
    authorization_methods                         = set(string)
    client_id                                     = string
    client_registration_endpoint                  = string
    display_name                                  = string
    grant_types                                   = set(string)
    name                                          = string
    resource_group_name                           = string
    bearer_token_sending_methods                  = optional(set(string))
    client_authentication_method                  = optional(set(string))
    client_secret                                 = optional(string)
    client_secret_key_vault_id                    = optional(string)
    client_secret_key_vault_secret_name           = optional(string)
    default_scope                                 = optional(string)
    description                                   = optional(string)
    resource_owner_password                       = optional(string)
    resource_owner_password_key_vault_id          = optional(string)
    resource_owner_password_key_vault_secret_name = optional(string)
    resource_owner_username                       = optional(string)
    support_state                                 = optional(bool)
    token_endpoint                                = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
    token_body_parameter = optional(list(object({
      name  = string
      value = string
    })))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        (v.client_secret_key_vault_id == null) == (v.client_secret_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both client_secret_key_vault_id and client_secret_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        (v.resource_owner_password_key_vault_id == null) == (v.resource_owner_password_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both resource_owner_password_key_vault_id and resource_owner_password_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        can(regex("^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$", v.name))
      )
    ])
    error_message = "[from validate.ApiManagementChildName: must match ^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        can(regex("^[0-9a-zA-Z-]{1,50}$", v.api_management_name))
      )
    ])
    error_message = "[from validate.ApiManagementServiceName: must match ^[0-9a-zA-Z-]{1,50}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        length(v.authorization_endpoint) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        alltrue([for x in v.authorization_methods : contains(["DELETE", "GET", "HEAD", "OPTIONS", "PATCH", "POST", "PUT", "TRACE"], x)])
      )
    ])
    error_message = "must be one of: \"DELETE\", \"GET\", \"HEAD\", \"OPTIONS\", \"PATCH\", \"POST\", \"PUT\", \"TRACE\""
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        length(v.client_id) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        length(v.client_registration_endpoint) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        length(v.display_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        alltrue([for x in v.grant_types : contains(["authorizationCode", "clientCredentials", "implicit", "resourceOwnerPassword"], x)])
      )
    ])
    error_message = "must be one of: \"authorizationCode\", \"clientCredentials\", \"implicit\", \"resourceOwnerPassword\""
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        v.bearer_token_sending_methods == null || (alltrue([for x in v.bearer_token_sending_methods : contains(["authorizationHeader", "query"], x)]))
      )
    ])
    error_message = "must be one of: \"authorizationHeader\", \"query\""
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        v.client_authentication_method == null || (alltrue([for x in v.client_authentication_method : contains(["Basic", "Body"], x)]))
      )
    ])
    error_message = "must be one of: \"Basic\", \"Body\""
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        v.token_body_parameter == null || alltrue([for item in v.token_body_parameter : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_authorization_servers : (
        v.token_body_parameter == null || alltrue([for item in v.token_body_parameter : (length(item.value) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
}

