# Difficulty 2 Comparison (`line-up` vs. 3 Difficulty-2 Exercises)

Generated from `config.json` via `jq` (`difficulty2_exercises.json` and `comparison_jq.json`) and local exercise files.

| Exercise | Difficulty | Tests (`.bats`) | `example.sh` Lines | `config.json` Topics | Key Bash Features Used |
| --- | --- | --- | --- | --- | --- |
| `line-up` | 2 | 25 | 17 | `control_flow_conditionals`, `pattern_matching`, `strings`, `text_formatting` | `case` glob pattern matching (`*11\|*12\|*13`, `*1`, `*2`, `*3`, `*)`), `${1}` suffix interpolation, `printf` formatting, functions & `$(...)` |
| `raindrops` | 2 | 18 | 36 | `control_flow_conditionals`, `input_validation`, `strings` | `$#` & `[[ =~ ]]` input validation, arithmetic `(( % ))`, string concatenation, `if/else`, `usage()` helper |
| `leap` | 2 | 13 | 24 | `boolean_logic`, `control_flow_conditionals`, `input_validation` | `$#` & `[[ =~ ]]` validation, compound `&&`/`||` boolean logic with `$(( % ))`, `if/else`, `usage()` helper |
| `pangram` | 2 | 10 | 9 | `string_transformation`, `strings` | Unix pipeline (`tr`, `fold`, `sort`, `wc`), `$(...)`, integer test `[[ -eq 26 ]]`, `&&` chaining |

## Rationale for `line-up` Metadata
- **`difficulty: 2` retained**: `line-up` has a compact 17-line solution with straightforward `case` branching and `printf` formatting, comparable in conceptual scope to `pangram` (9 lines), `leap` (24 lines), and `raindrops` (36 lines).
- **`topics` added**: `["control_flow_conditionals", "pattern_matching", "strings", "text_formatting"]` — all existing canonical topic identifiers in `config.json`, matching the exercise's ordinal-suffix `case` pattern matching and `printf` string formatting.
