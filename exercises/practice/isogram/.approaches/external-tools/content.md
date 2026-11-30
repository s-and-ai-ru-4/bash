# External tools (`tr`, `sort`, `uniq`)

```bash
#!/usr/bin/env bash

main() {
    local duplicates
    duplicates=$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]' | tr -cd '[:lower:]' | fold -w 1 | sort | uniq -d)
    if [[ -n "${duplicates}" ]]; then
        echo "false"
    else
        echo "true"
    fi
}

main "$@"
```

## How it works

This approach chains standard Unix text utilities in a single pipeline:

1. **`printf '%s' "$1"`:** Safely outputs the raw input without interpreting escape sequences or flags.
2. **`tr '[:upper:]' '[:lower:]'`:** Converts all uppercase letters to lowercase.
3. **`tr -cd '[:lower:]'`:** Deletes (`-d`) everything except (`-c`) lowercase letters, removing spaces, hyphens, and punctuation.
4. **`fold -w 1`:** Splits the stream into one character per line so `sort` and `uniq` can process individual letters.
5. **`sort | uniq -d`:** Sorts the letters and prints only duplicated lines (`-d`). If `duplicates` is non-empty, the input is not an isogram.

## Trade-offs

- **Pros:** Very concise, declarative, and works even on older Bash versions (such as Bash 3.2 on macOS) because it avoids `${1,,}`.
- **Cons:** Spawns multiple external processes in a pipeline, making it slightly slower than a pure-Bash loop for very short strings.
