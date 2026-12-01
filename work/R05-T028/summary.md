# Task R05-T028 (Issue #28) — `line-up` Metadata Audit & Evidence

- Student: Manvi Chaudhary (2601010211)
- Branch: `student/2601010211/R05-T028`

## Changes Made
- Updated ONLY the `line-up` entry in `config.json` (kept `"difficulty": 2`, `"practices": []`, `"prerequisites": []`; added `"topics": ["control_flow_conditionals", "pattern_matching", "strings", "text_formatting"]`).

## Done-When Checklist Audit

- [x] **The `line-up` entry (difficulty 2, empty topics) gains topics about ordinal suffixes/string formatting; only that entry changes**: Verified in `work/R05-T028/config_diff.txt` (`+7/-1` lines exclusively in the `line-up` object).
- [x] **`jq` comparison with 3 other difficulty-2 exercises in the evidence**: Verified in `work/R05-T028/difficulty2_exercises.json`, `work/R05-T028/comparison_jq.json`, and `work/R05-T028/comparison.md` (comparing `line-up` with `raindrops`, `leap`, and `pangram` on test counts, `example.sh` lines, topics, and Bash features).
- [x] **`configlet lint` passes (`line-up`)**: Verified in `work/R05-T028/configlet_lint.txt` (`Basic linting finished successfully`, exit code 0).
- [x] **Code change and `work/R05-T028/` committed on `student/2601010211/R05-T028`**: Committed cleanly on `student/2601010211/R05-T028`.
