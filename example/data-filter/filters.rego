# METADATA
# scope: package
# compile:
#   unknowns:
#     - input.users
#     - input.products
package filters

import rego.v1

user := input.user

include if {
        input.users.name == user
        input.budget != "low"
}

include if {
        input.users.name == user
        input.budget == "low"
        input.products.price < 500
}

include if input.products.price == "free"
