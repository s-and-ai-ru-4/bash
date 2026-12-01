# Task R05-T029 (Issue #29) — Optional ShellCheck in `bin/validate_one_exercise`

- Student: Manvi Chaudhary (2601010211)
- Branch: `student/2601010211/R05-T029`

## Scripts Reviewed (Step 1)
- `bin/validate_one_exercise`: Validates a single exercise by checking `.meta/config.json`, verifying exactly one commented skip directive (for practice exercises other than `hello-world`), copying files to a temp dir, and running `bats` (locally or in Docker `-D`).
- `bin/validate_exercises`: Iterates over `exercises/*/*` and invokes `bin/validate_one_exercise` on each (with `set -o errexit`).
- `bin/generate_tests`: Loads `canonical-data.json` from `problem-specifications` and `tests.toml`, renders `.meta/template.j2` via Jinja2, and updates the `.bats` test file if content (excluding `generated on`) changed.
- `.github/scripts/ci`: Runs `bin/validate_exercises` across all exercises.
- `.github/scripts/pr`: Extracts unique exercise directories from PR-changed files and runs `bin/validate_one_exercise` on each.

## Implementation & Policy (Step 2)
- Added an optional ShellCheck check on `${solution}` (`.meta/example.sh` or `.meta/exemplar.sh`) in `bin/validate_one_exercise`:
  - If `shellcheck` is installed: runs `shellcheck "${solution}"`; prints `ShellCheck: ${solution} passed` on success, or `Warning: ShellCheck reported issues in ${solution} (non-fatal)` to stderr on non-zero exit.
  - **Policy:** ShellCheck warnings are **non-fatal (warn only)** and do not fail validation, keeping `bin/validate_exercises` compatible with existing examples such as `exercises/practice/beer-song/.meta/example.sh` (which is also excluded in `.github/workflows/shellcheck.yml`).
  - If `shellcheck` is not installed: prints `Skipping ShellCheck: shellcheck is not installed` to stderr and continues.

## Verification & Demo (Steps 3–4)
- `exercises/practice/darts` before change: `darts_before.txt` (17/17 tests passed, no ShellCheck output).
- `exercises/practice/darts` after change (with `shellcheck`): `darts_after.txt` (`ShellCheck: .meta/example.sh passed`, 17/17 tests passed).
- `exercises/practice/darts` after change (without `shellcheck` in `PATH`): `darts_no_shellcheck.txt` (`Skipping ShellCheck: shellcheck is not installed`, 17/17 tests passed).
- `exercises/practice/beer-song` (non-fatal warning demo): `beer_song_warning.txt` (ShellCheck SC2155/SC2086 reported with `Warning: ShellCheck reported issues in .meta/example.sh (non-fatal)`, 11/11 tests passed).
- `shellcheck bin/validate_one_exercise`: passed (`shellcheck_validator.txt`).
- `bin/validate_exercises`: exited 1 at `exercises/practice/affine-cipher` due to macOS BSD `paste` incompatibility (`usage: paste [-s] [-d delimiters] file ...`, unrelated to `validate_one_exercise` or ShellCheck; see `validate_exercises.txt`).
- `bin/generate_tests`: completed across all templated exercises without errors (`generate_tests_all.txt`; unrelated `.bats` updates were restored via `git checkout -- exercises/`).

## Done-When Checklist Audit
- [x] `bin/validate_one_exercise` runs `shellcheck .meta/example.sh` when installed and prints a clear skip message when not (`darts_after.txt`, `darts_no_shellcheck.txt`).
- [x] Demo on `exercises/practice/darts` shows ShellCheck result before and after (`darts_before.txt`, `darts_after.txt`).
- [x] Policy on ShellCheck warnings (warn-only / non-fatal) is explicitly stated and implemented consistently (`validator_diff.txt`, `beer_song_warning.txt`).
- [x] `shellcheck` passes on `bin/validate_one_exercise` (`shellcheck_validator.txt`); `bin/generate_tests` completed across all templated exercises (note: `bin/validate_exercises` stopped at `affine-cipher` on macOS due to BSD `paste` syntax).
- [x] Code change and `work/R05-T029/` committed on `student/2601010211/R05-T029`.
