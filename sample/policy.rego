package policy

default allow = false

allow if {
    1 == 1
    2 == 3
}

allow if input.user.roles[_] == "admin"

allow if input.request.path == "/public"

allow if {
    startswith(input.request.path, "/public")
    input.request.method == "GET"
}