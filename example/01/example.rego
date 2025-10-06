package example

allow if {
	input.subject.clearance_level >= data.reports[_].clearance_level
}
