# Bash-specific instructions

Pass the legacy score-to-letters mapping as a JSON string in the first command-line argument, and print the transformed lowercase letter-to-score mapping as compact JSON (`jq -c` format) to stdout.

For example:

```bash
bash etl.sh '{"1":["A"]}'
# {"a":1}
```
