```bash
opa eval --data document.rego --input input.json 'data.partial.object.document.allow'
```

opa eval -fsource --partial -d ex.rego -u input.subject -i input.json 'data.example.allow' --format pretty

opa eval -fsource --partial --data document.rego -u input.document --input input.json 'data.object.document.allow'

opa eval --partial --data document.rego --input input.json 'data.object.document.allow' --format=pretty

```bash
opa run --server .
```
