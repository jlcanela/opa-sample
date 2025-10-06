package filters

import rego.v1

include if {
	input.fruits.colour in {"blue", "green"}
}

include if {
	input.fruits.colour == input.colour
}
