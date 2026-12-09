output "datazone_policy_grants_created_at" {
  description = "Map of created_at values across all datazone_policy_grants, keyed the same as var.datazone_policy_grants except keys with no created_at are omitted"
  value       = { for k, v in aws_datazone_policy_grant.datazone_policy_grants : k => v.created_at if v.created_at != null && length(v.created_at) > 0 }
}
output "datazone_policy_grants_created_by" {
  description = "Map of created_by values across all datazone_policy_grants, keyed the same as var.datazone_policy_grants except keys with no created_by are omitted"
  value       = { for k, v in aws_datazone_policy_grant.datazone_policy_grants : k => v.created_by if v.created_by != null && length(v.created_by) > 0 }
}
output "datazone_policy_grants_detail" {
  description = "Map of detail values across all datazone_policy_grants, keyed the same as var.datazone_policy_grants except keys with no detail are omitted"
  value       = { for k, v in aws_datazone_policy_grant.datazone_policy_grants : k => v.detail if v.detail != null && length(v.detail) > 0 }
}
output "datazone_policy_grants_domain_identifier" {
  description = "Map of domain_identifier values across all datazone_policy_grants, keyed the same as var.datazone_policy_grants except keys with no domain_identifier are omitted"
  value       = { for k, v in aws_datazone_policy_grant.datazone_policy_grants : k => v.domain_identifier if v.domain_identifier != null && length(v.domain_identifier) > 0 }
}
output "datazone_policy_grants_entity_identifier" {
  description = "Map of entity_identifier values across all datazone_policy_grants, keyed the same as var.datazone_policy_grants except keys with no entity_identifier are omitted"
  value       = { for k, v in aws_datazone_policy_grant.datazone_policy_grants : k => v.entity_identifier if v.entity_identifier != null && length(v.entity_identifier) > 0 }
}
output "datazone_policy_grants_entity_type" {
  description = "Map of entity_type values across all datazone_policy_grants, keyed the same as var.datazone_policy_grants except keys with no entity_type are omitted"
  value       = { for k, v in aws_datazone_policy_grant.datazone_policy_grants : k => v.entity_type if v.entity_type != null && length(v.entity_type) > 0 }
}
output "datazone_policy_grants_grant_id" {
  description = "Map of grant_id values across all datazone_policy_grants, keyed the same as var.datazone_policy_grants except keys with no grant_id are omitted"
  value       = { for k, v in aws_datazone_policy_grant.datazone_policy_grants : k => v.grant_id if v.grant_id != null && length(v.grant_id) > 0 }
}
output "datazone_policy_grants_policy_type" {
  description = "Map of policy_type values across all datazone_policy_grants, keyed the same as var.datazone_policy_grants except keys with no policy_type are omitted"
  value       = { for k, v in aws_datazone_policy_grant.datazone_policy_grants : k => v.policy_type if v.policy_type != null && length(v.policy_type) > 0 }
}
output "datazone_policy_grants_principal" {
  description = "Map of principal values across all datazone_policy_grants, keyed the same as var.datazone_policy_grants except keys with no principal are omitted"
  value       = { for k, v in aws_datazone_policy_grant.datazone_policy_grants : k => v.principal if v.principal != null && length(v.principal) > 0 }
}
output "datazone_policy_grants_region" {
  description = "Map of region values across all datazone_policy_grants, keyed the same as var.datazone_policy_grants except keys with no region are omitted"
  value       = { for k, v in aws_datazone_policy_grant.datazone_policy_grants : k => v.region if v.region != null && length(v.region) > 0 }
}

