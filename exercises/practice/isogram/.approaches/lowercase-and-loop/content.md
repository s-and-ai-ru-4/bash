# Lowercase and loop

```bash
#!/usr/bin/env bash

main() {
    local input="${1,,}"
    local letters="${input//[^a-z]/}"
    local seen=""
    local i ch

    for (( i = 0; i < ${#letters}; i++ )); do
        ch="${letters:i:1}"
        if [[ "${seen}" == *"${ch}"* ]]; then
            echo "false"
            return 0
        fi
        seen+="${ch}"
    done

    echo "true"
}

main "$@"
```

## How it works

1. **Case-folding (`${1,,}`):** Bash 4+ parameter expansion converts the entire input string to lowercase in one step.
2. **Filtering (`${input//[^a-z]/}`):** Removes all non-letter characters such as spaces and hyphens so only ASCII letters remain.
3. **Character loop (`${letters:i:1}`):** Iterates through each letter and checks whether it already appears in `seen` using pattern matching (`[[ "${seen}" == *"${ch}"* ]]`).
4. **Early exit:** As soon as a duplicate letter is found, the function prints `false` and returns immediately without scanning the rest of the string.

## Trade-offs

- **Pros:** Pure Bash with no external processes (`tr`, `sort`, etc.), fast startup, and short-circuits on the first duplicate.
- **Cons:** Requires Bash 4.0 or newer for the `${1,,}` lowercase expansion.
