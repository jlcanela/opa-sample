package filters

include if {
	input.fruits.name == "banana"                # LHS unknown, RHS constant
	# input.fruits.price <= input.user.budget      # LHS unknown, RHS known.
	# input.user.fav_colour == input.fruits.colour # LHS known, RHS unknown.
}
