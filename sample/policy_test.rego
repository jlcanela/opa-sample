package policy_test

import data.policy.allow

test_allow_is_not_true_by_default if # allow is undefined if no input
    not allow

test_allow_if_admin if
    allow with input as {
        "user": {
            "roles": [ "admin" ]
        }
    }

test_allow_if_not_admin if
    not allow with input as {
        "user": {
            "roles": [ "developer" ]
        }
    }

test_allow_if_public if
    allow with input as {
        "request": {
            "path": "/public"
        }
    }

test_allow_if_public_and_get if {
    allow with input as {
        "request": {
            "path": "/public",
            "method": "GET"
        }
    }
    allow with input as {
        "request": {
            "path": "/public/pictures",
            "method": "GET"
        }
    }
}

test_not_allow_if_public_and_not_get if {
    not allow with input as {
        "request": {
            "path": "/public/users",
            "method": "PUT"
        }
    }
    not allow with input as {
        "request": {
            "path": "/public/users",
            "method": "DELETE"
        }
    }
}
