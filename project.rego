# package app.ui_access

# import rego.v1

# default allow = false

# # Allow project managers to read ProjectUI resources
# allow {
#     input.action == "read"
#     input.resourceType == "App::ProjectUI"
#     user_is_project_manager
# }

# # Permit access to specific ProjectUI for a user based on a template link (ownership)
# allow {
#     input.action == "read"
#     input.resourceType == "App::ProjectUI"
#     input.resourceId == ui_owner.resource_id
#     input.userId == ui_owner.user_id
# }

# user_is_project_manager {
#     some i
#     input.roles[i] == "project-manager"
# }

# # Template mapping for fine-grained ownership rules
# ui_owner := owner {
#     some owner
#     ui_owners[owner]
# }

# # For demonstration: to be filled/loaded from data.json
# ui_owners := data.project_ui_owners

package project

import rego.v1

default allow = false

allow if {
    input.action == "read"
    input.resourceType == "App::ProjectUI"
    input.user.roles[_] == "project-manager"
}

allow if {
    input.action == "read"
    input.resourceType == "App::ProjectUI"
    input.user.id == input.projects.owner_id
}
