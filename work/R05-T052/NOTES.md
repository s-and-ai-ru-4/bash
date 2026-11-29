# R05-T052 Notes: `grep` Test Template

## Summary

Created `exercises/practice/grep/.meta/template.j2` to regenerate `exercises/practice/grep/grep.bats` from `problem-specifications/exercises/grep/canonical-data.json` and `exercises/practice/grep/.meta/tests.toml`.

The template:

- emits the standard `{{ header }}` (`#!/usr/bin/env bats`, `load bats-extra`, `# generated on ...`);
- reproduces `setup()` and `teardown()` with the exact `iliad.txt`, `midsummer-night.txt`, and `paradise-lost.txt` heredoc fixtures;
- loops over all 25 flattened canonical `cases`, preserving the `# Test grepping a single file` and `# Multiple files` section comments, `#[[ $BATS_RUN_SKIPPED == "true" ]] || skip` on the first test, and `expected`, `pattern`, `flags`, and `files` formatting.

## Problems Hit and Fixes

1. **Function name prefix from group descriptions**:
   `bin/generate_tests` prepends the canonical group descriptions (`Test grepping a single file` / `Test grepping multiple files at once`) to `case.test_name`, whereas `grep.bats` omits the group prefix (e.g. `test_one_file_one_match_no_flags`).
   Fixed in `template.j2` by stripping `test_grepping_a_single_file_` and `test_grepping_multiple_files_at_once_` from `case.test_name`.

2. **Description mismatch on UUID `aeee1ef3-93c7-4cd5-af10-876f8c9ccc73`**:
   `canonical-data.json` uses `"Multiple files, several matches, print file names flag"`, while `.meta/tests.toml` and `grep.bats` use `"Multiple files, one match, print file names flag"`.
   Fixed with a targeted `case.uuid` override in `template.j2` so the regenerated test name matches `grep.bats` identically.

3. **Flag order difference on UUID `9c4f7f9a-a555-4e32-bb06-4b8f8869b2cb`**:
   `canonical-data.json` lists `["-n", "-l", "-x", "-i"]`, whereas `grep.bats` uses `flags=(-n -l -i -x)`.
   Fixed with a targeted `case.uuid` override in `template.j2` so `git diff` has zero non-date changes.

4. **Whitespace and blank lines**:
   Preserved the exact blank line before `test_one_file_several_matches_match_entire_lines_flag`, the trailing spaces on three `flags=(...)` lines and after `# Multiple files`, and `#[[` without a space on the first test so the only difference from the original `grep.bats` is the `# local version: 1.2.0.0` -> `# generated on ...` line.

5. **Generator CLI flag**:
   `bin/generate_tests` in this repository accepts `--pull` (pulling is off by default) and does not define a `--no-pull` flag, so `python3 bin/generate_tests grep` was used.

6. **macOS toolchain requirements**:
   Installed Homebrew `bash` (5.3.20), `bats-core` (1.14.0), GNU `grep` (`ggrep` 3.12), and `shellcheck` (0.11.0), plus `jinja2` (3.1.6), `bin/configlet` (4.0.3), and `problem-specifications` so `bin/generate_tests`, `bin/validate_one_exercise`, `bin/configlet lint`, and `shellcheck` all ran and passed locally.
