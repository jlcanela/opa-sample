package example

allow if {
	input.subject.clearance_level >= data.reports[_].clearance_level
	exceptions[input.subject.name]
}

exceptions contains "bob"
exceptions contains "alice"
