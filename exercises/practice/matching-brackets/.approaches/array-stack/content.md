# Using an indexed array as a stack

```bash
#!/usr/bin/env bash
main() {
    local input="$1"
    local -a stack=()
    local i char len
    for ((i = 0; i < ${#input}; i++)); do
        char="${input:i:1}"
case "$char" in
    '(') stack+=(')') ;;
    '[') stack+=(']') ;;
    '{') stack+=('}') ;;
    ')' | ']' | '}')
        len=${#stack[@]}
        ((len > 0)) && [[ "${stack[len - 1]}" == "$char" ]] || { echo false; exit 0; }
        unset 'stack[len - 1]'
        ;;
esac
    done
    ((${#stack[@]} == 0)) && echo true || echo false
}
main "$@"
```

## How it works

Push expected closing brackets onto `stack`, pop on valid match via `unset 'stack[len - 1]'`, and check that `stack` is empty at the end.
