package example

allow if {
	input.subject.clearance_level >= data.reports[_].clearance_level
}

allow if {
	data.break_glass = true
}
