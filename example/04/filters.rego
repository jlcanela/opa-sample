package filters

# METADATA
# scope: document
# compile:
#   unknowns: [input.fruits]
include if input.fruits.name == input.favorite

include if {
	input.fruits.name == "apple"
	not input.favorite
}
