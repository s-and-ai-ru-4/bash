# Task R05-T032 (Issue #26) — Simple Cipher Template Evidence

- Student: Manvi Chaudhary (2601010211)
- Branch: `student/2601010211/R05-T032`
- Implementation Commit: `715443b` (`Add template.j2 for simple-cipher (R05-T032)`)

## Summary of Changes

1. Created `exercises/practice/simple-cipher/.meta/template.j2` looping over canonical `cases` from `problem-specifications/exercises/simple-cipher/canonical-data.json`:
   - Reordered the `Random key cipher` group so the `key` check (`test_can_generate_a_random_key`) appears first with the commented skip directive, followed by `test_can_encode_random`, `test_can_decode_random`, and `test_is_reversible_random` (preserving the random-key encode/decode round-trip structure).
   - Rendered all 8 `Substitution cipher` cases dynamically from `cases`, preserving `test_is_reversible` round-trip structure and `assert_output "$key"` when `case.expected == case.input.key`.
   - Included the 4 bash-specific tests (`test_plaintext_is_lowercased`, `test_ciphertext_is_lowercased`, `test_key_must_be_lowercase`, `test_key_must_be_letters`) for a total of 16 tests.
2. Regenerated `exercises/practice/simple-cipher/simple_cipher.bats` using `bin/generate_tests simple-cipher` (Note: `bin/generate_tests` defaults to no-pull and does not define a `--no-pull` flag; run via `/tmp/venv/bin/python3 bin/generate_tests simple-cipher`).
3. Diff against `HEAD~1` (`c4941b3`) shows only line 4 changed (`# local version: 2.0.0.1` -> `# generated on 2026-12-01T03:46:05+00:00`).

## Verification

- `bin/validate_one_exercise exercises/practice/simple-cipher`: Passed all 16/16 tests (`validate_one_exercise.txt`).
- `bin/configlet lint`: Passed (`configlet_lint.txt`).
- `generate_tests` diff & idempotency check: Only date header line differs (`generate_tests_diff.txt`).
