# Task R05-T030 (Issue #30) — `resistor-color-tolerance` Practice Exercise

- Student: Manvi Chaudhary (2601010211)
- Branch: `student/2601010211/R05-T030`
- Exercise Commit: `45afe38` (`Add practice exercise resistor-color-tolerance (R05-T030)`)
- Reference / Source Link (from `metadata.toml` and `.meta/config.json`): https://github.com/exercism/python/tree/main/exercises/practice/resistor-color-expert

## CLI Interface & Output Format
- **Invocation**: `bash resistor_color_tolerance.sh <color1> [<color2> <color3> <color4> [<color5>]]` (1, 4, or 5 positional arguments).
- **Output format**:
  - 1 band (`black`): `"0 ohms"` (no tolerance).
  - 4 or 5 bands: `"<value> <unit> <tolerance>"`, where `<unit>` is `ohms`, `kiloohms`, `megaohms`, or `gigaohms`, `<value>` strips trailing fractional zeros (e.g., `7.3`, `2.54`, `1`), and `<tolerance>` is `±0.05%`..`±10%`.
  - First test (`test_orange_orange_black_and_red`): `orange orange black red` → `"33 ohms ±2%"`.
- **Canonical cases**: All 13 UUIDs are present in `exercises/practice/resistor-color-tolerance/.meta/tests.toml` (`c001757b-d388-4f42-9987-23e42bc22d68` is `include = false` because `a182cca5-4f3c-49f2-8d46-709d11624353` reimplements it). All 12 active canonical cases are supported in Bash (including floating-point values) plus 4 error-handling tests (16 total tests).

## Verification
- `bin/validate_one_exercise exercises/practice/resistor-color-tolerance`: **16/16 passed** (`validate_one_exercise.txt`).
- `bin/configlet lint`: **Passed** (`configlet_lint.txt`).
- `bin/configlet sync -o --exercise resistor-color-tolerance`: **Up to date** (`configlet_sync.txt`).
- `shellcheck` on `.meta/example.sh` and `resistor_color_tolerance.sh`: **Passed** (`shellcheck.txt`).

## Done-When Checklist Audit
- [x] New `exercises/practice/resistor-color-tolerance/` with stub (`resistor_color_tolerance.sh`), `.meta/example.sh`, `.meta/tests.toml` (13 UUIDs), `.meta/template.j2`, and generated `resistor_color_tolerance.bats`.
- [x] First test: `orange`, `orange`, `black`, `red` → `"33 ohms ±2%"` (value `33`, unit `ohms`, tolerance `±2%`) with output format documented.
- [x] Generated tests pass with `.meta/example.sh` (`16/16`); `config.json` entry added; validator, `configlet lint`, `configlet sync`, and reference link documented in `work/R05-T030/`.
- [x] Code change and `work/R05-T030/` evidence committed on `student/2601010211/R05-T030`.
