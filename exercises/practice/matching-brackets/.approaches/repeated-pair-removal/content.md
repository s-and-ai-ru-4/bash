# Repeated pair removal with parameter expansion

```bash
#!/usr/bin/env bash
main() {
    local brackets prev=""
    brackets=$(printf '%s' "$1" | tr -cd '()[]{}')
    while [[ "$brackets" != "$prev" ]]; do
        prev="$brackets"
        brackets="${brackets//\(\)/}"
        brackets="${brackets//\[\]/}"
        brackets="${brackets//\{\}/}"
    done
    [[ -z "$brackets" ]] && echo true || echo false
}
main "$@"
```

## How it works

Filter non-bracket characters with `tr -cd '()[]{}'`, repeatedly strip adjacent matching pairs until fixed point, and check if the string is empty.
