# Task R05-T033 (Issue #27) — Yacht Mutation Testing & Coverage Evidence

- Student: Manvi Chaudhary (2601010211)
- Branch: `student/2601010211/R05-T033`

## Mutants Tested (8 total, `work/R05-T033/mutants/`)

| Mutant | Mutation | Baseline (29 tests) | After (30 tests) |
| --- | --- | --- | --- |
| `m01_full_house_accepts_four_of_a_kind.sh` | `full_house()`: `2\|3)` → `2\|3\|4)` | **SURVIVED** | **KILLED** (`not ok 30 test_four_of_a_kind_smaller_die_is_not_a_full_house`) |
| `m02_four_of_a_kind_accepts_full_house.sh` | `four_of_a_kind()`: `[45]` → `[345]` | KILLED (`not ok 19`) | KILLED (`not ok 19`) |
| `m03_yacht_as_choice_returns_50.sh` | `choice`: returns `50` when all dice match | KILLED (`not ok 29`) | KILLED (`not ok 29`) |
| `m04_yacht_as_choice_hardcodes_10.sh` | `choice`: returns `10` when all dice match | **SURVIVED** | **SURVIVED** |
| `m05_four_of_a_kind_uses_max_die.sh` | `four_of_a_kind()`: uses max die × 4 | **SURVIVED** | **SURVIVED** |
| `m06_yacht_accepts_two_distinct_values.sh` | `yacht()`: `${#grp[@]} == 1` → `<= 2` | **SURVIVED** | **SURVIVED** |
| `m07_twos_ignores_count.sh` | `twos`: returns `2` if any `2` exists | **SURVIVED** | **SURVIVED** |
| `m08_choice_skips_1_and_4.sh` | `choice`: skips `1` and `4` when summing | **SURVIVED** | **SURVIVED** |

## Root Cause of `m01` Survival & Fix

In `exercises/practice/yacht/.meta/example.sh`, `full_house()` inspects only the lowest die face in `${!grp[@]}` (`for die in "${!grp[@]}"; do ... return; done`). The existing test `test_four_of_a_kind_is_not_a_full_house` (`1 4 4 4 4`) always hits `grp[1]=1` first, so mutating `2|3)` to `2|3|4)` survived all 29 tests.

Added `test_four_of_a_kind_smaller_die_is_not_a_full_house` (`"full house" 1 1 1 1 4` → `"0"`) to `exercises/practice/yacht/.meta/template.j2` and regenerated `exercises/practice/yacht/yacht.bats` (now 30 tests).

## Done-When Checklist Audit

- [x] **6+ mutants created and tested in temp copy (`run_mutants.sh`)**: 8 mutants created in `work/R05-T033/mutants/` and executed via `work/R05-T033/run_mutants.sh`.
- [x] **Surviving mutants recorded**: Recorded in `mutants_before.txt` (6 survived: `m01`, `m04`, `m05`, `m06`, `m07`, `m08`) and `mutants_after.txt` (5 survived after `m01` killed).
- [x] **Hand-written `@test` block added to `template.j2` & `yacht.bats` regenerated with 30 tests**: Verified (`grep -c '# @test' exercises/practice/yacht/yacht.bats` = `30`).
- [x] **New `@test` kills surviving mutant and passes with `example.sh`**: `m01_full_house_accepts_four_of_a_kind.sh` killed by test 30; `bin/validate_one_exercise exercises/practice/yacht` passed `30/30` (`validate_one_exercise.txt`); `bin/configlet lint` passed (`configlet_lint.txt`).
- [x] **Code and `work/R05-T033/` committed on `student/2601010211/R05-T033`**: Committed cleanly on `student/2601010211/R05-T033`.
