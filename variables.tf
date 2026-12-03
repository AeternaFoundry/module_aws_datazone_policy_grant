variable "datazone_policy_grants" {
  description = <<EOT
Map of datazone_policy_grants, attributes below
Required:
    - domain_identifier
    - entity_identifier
    - entity_type
    - policy_type
Optional:
    - region
    - detail (block):
        - add_to_project_member_pool (optional, block):
            - include_child_domain_units (optional)
        - create_asset_type (optional, block):
            - include_child_domain_units (optional)
        - create_domain_unit (optional, block):
            - include_child_domain_units (optional)
        - create_environment (optional, block):
        - create_environment_from_blueprint (optional, block):
        - create_environment_profile (optional, block):
            - domain_unit_id (optional)
        - create_form_type (optional, block):
            - include_child_domain_units (optional)
        - create_glossary (optional, block):
            - include_child_domain_units (optional)
        - create_project (optional, block):
            - include_child_domain_units (optional)
        - create_project_from_project_profile (optional, block):
            - include_child_domain_units (optional)
            - project_profiles (optional)
        - delegate_create_environment_profile (optional, block):
        - override_domain_unit_owners (optional, block):
            - include_child_domain_units (optional)
        - override_project_owners (optional, block):
            - include_child_domain_units (optional)
        - use_asset_type (optional, block):
            - domain_unit_id (optional)
    - principal (block):
        - domain_unit (optional, block):
            - all_domain_units_grant_filter (optional, block):
            - domain_unit_designation (required)
            - domain_unit_identifier (optional)
        - group (optional, block):
            - group_identifier (required)
        - project (optional, block):
            - domain_unit_filter (optional, block):
                - domain_unit (required)
                - include_child_domain_units (optional)
            - project_designation (required)
            - project_identifier (optional)
        - user (optional, block):
            - all_users_grant_filter (optional, block):
            - user_identifier (optional)
EOT

  type = map(object({
    domain_identifier = string
    entity_identifier = string
    entity_type       = string
    policy_type       = string
    region            = optional(string)
    detail = optional(list(object({
      add_to_project_member_pool = optional(list(object({
        include_child_domain_units = optional(bool)
      })))
      create_asset_type = optional(list(object({
        include_child_domain_units = optional(bool)
      })))
      create_domain_unit = optional(list(object({
        include_child_domain_units = optional(bool)
      })))
      create_environment = optional(list(object({
      })))
      create_environment_from_blueprint = optional(list(object({
      })))
      create_environment_profile = optional(list(object({
        domain_unit_id = optional(string)
      })))
      create_form_type = optional(list(object({
        include_child_domain_units = optional(bool)
      })))
      create_glossary = optional(list(object({
        include_child_domain_units = optional(bool)
      })))
      create_project = optional(list(object({
        include_child_domain_units = optional(bool)
      })))
      create_project_from_project_profile = optional(list(object({
        include_child_domain_units = optional(bool)
        project_profiles           = optional(list(string))
      })))
      delegate_create_environment_profile = optional(list(object({
      })))
      override_domain_unit_owners = optional(list(object({
        include_child_domain_units = optional(bool)
      })))
      override_project_owners = optional(list(object({
        include_child_domain_units = optional(bool)
      })))
      use_asset_type = optional(list(object({
        domain_unit_id = optional(string)
      })))
    })))
    principal = optional(list(object({
      domain_unit = optional(list(object({
        all_domain_units_grant_filter = optional(list(object({
        })))
        domain_unit_designation = string
        domain_unit_identifier  = optional(string)
      })))
      group = optional(list(object({
        group_identifier = string
      })))
      project = optional(list(object({
        domain_unit_filter = optional(list(object({
          domain_unit                = string
          include_child_domain_units = optional(bool)
        })))
        project_designation = string
        project_identifier  = optional(string)
      })))
      user = optional(list(object({
        all_users_grant_filter = optional(list(object({
        })))
        user_identifier = optional(string)
      })))
    })))
  }))
}

