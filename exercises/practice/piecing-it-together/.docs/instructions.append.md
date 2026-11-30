# Command-Line Interface

Pass the known puzzle attributes as `key=value` arguments:

```bash
bash piecing_it_together.sh pieces=1000 aspectRatio=1.6
```

Print the completed puzzle details to stdout, one `key: value` pair per line in this order:

```text
pieces: 1000
border: 126
inside: 874
rows: 25
columns: 40
aspectRatio: 1.6
format: landscape
```

If the provided information is insufficient or contradictory, print an error message (`Insufficient data` or `Contradictory data`) and exit with a non-zero status.
