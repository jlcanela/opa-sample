package object.document

default allow = false

allow if {
    input.user.roles[_].name = "admin"
}

allow if {
    input.user.roles[_].name = "document readers"
    input.document.ownerName = input.user.name
    input.document.classificationLevels <= 1
}

allow if {
    input.user.roles[_].name = "document power readers"
    input.document.classificationLevels <= 9
}
