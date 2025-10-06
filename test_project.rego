package project_test

import rego.v1

import data.project.allow

test_default_deny if {
    not allow with input as {}
}

test_allow_projectui_for_project_manager if {
    allow with input as  {
        "action" : "read",
        "resourceType": "App::ProjectUI",
        "user": {
            "id": "john_id",
            "roles": [ "project-manager" ]
        }
    }
}

test_deny_projectui_for_non_project_manager if {
    not allow with input as  {
        "action" : "read",
        "resourceType": "App::ProjectUI",
        "user": {
            "id": "john_id",
            "roles": [ "non-project-manager" ]
        }
    }
}

# "action": "create",
# "resourceType": "App::Template",
# "userId": "u1",
# "roles": ["admin"]
