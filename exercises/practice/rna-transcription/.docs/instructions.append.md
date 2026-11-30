## Bash-specific guidance

Your script receives the DNA sequence as its first positional argument (`$1`) and prints the resulting RNA sequence or error message to standard output.

- **Character mapping (`tr` vs. parameter expansion):** External tools like `tr` can translate characters in a pipeline, while pure-Bash constructs (such as parameter expansion or loops) avoid spawning external processes. Make sure your mapping handles all four valid DNA nucleotides (`G`, `C`, `T`, `A`) consistently.
- **Empty strings:** An empty input string (`""`) is valid and should produce empty output with a `0` exit status. Be careful not to treat an empty string as an error.
- **Invalid characters:** Any character outside `G`, `C`, `T`, and `A`—including RNA's own `'U'` (`uracil`), digits, or mixed invalid strings—should be rejected with `"Invalid nucleotide detected."` rather than silently passed through or partially translated.

### Verified examples

- Empty DNA string `""` produces empty output (`""`):
  ```bash
  bash rna_transcription.sh ""
  # output: (empty)
  ```
- Single nucleotide `"G"` transcribes to `"C"`:
  ```bash
  bash rna_transcription.sh "G"
  # output: C
  ```
- Multi-nucleotide sequence `"ACGTGGTCTTAA"` transcribes to `"UGCACCAGAAUU"`:
  ```bash
  bash rna_transcription.sh "ACGTGGTCTTAA"
  # output: UGCACCAGAAUU
  ```
- Invalid inputs such as `"U"`, `"XXX"`, `"123"`, or `"ACGTUXXX"` output `"Invalid nucleotide detected."`:
  ```bash
  bash rna_transcription.sh "ACGTUXXX"
  # output: Invalid nucleotide detected.
  ```
