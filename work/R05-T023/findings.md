# R05-T023 Mutation Testing Findings (`roman-numerals`)

## Baseline Analysis (27 tests)

Eight mutants of `exercises/practice/roman-numerals/.meta/example.sh` were created in `work/R05-T023/mutants/` and evaluated in temporary copies using `work/R05-T023/run_mutants.sh`:

| Mutant | Mutation Type | Target | Baseline (27 tests) | After `test_440_is_cdxl` (28 tests) |
| --- | --- | --- | --- | --- |
| `mutant_01_drop_iv.sh` | Drop case | `4` (`IV`) | KILLED (`2 failed`, e.g. `test_4_is_iv`) | KILLED (`2 failed`, e.g. `test_4_is_iv`) |
| `mutant_02_drop_cm.sh` | Drop case | `900` (`CM`) | KILLED (`2 failed`, e.g. `test_911_is_cmxi`) | KILLED (`2 failed`, e.g. `test_911_is_cmxi`) |
| `mutant_03_drop_cd.sh` | Drop case | `400` (`CD`) | KILLED (`1 failed`, e.g. `test_402_is_cdii`) | KILLED (`2 failed`, e.g. `test_402_is_cdii`) |
| `mutant_04_flip_cmp_global.sh` | Flip comparison | `>=` to `>` globally | KILLED (`27 failed`, e.g. `test_1_is_i`) | KILLED (`28 failed`, e.g. `test_1_is_i`) |
| `mutant_05_boundary_ix_8.sh` | Change boundary | `9` (`IX`) to `8` | KILLED (`6 failed`, e.g. `test_9_is_ix`) | KILLED (`6 failed`, e.g. `test_9_is_ix`) |
| `mutant_06_swap_xc_l.sh` | Swap order | `50` (`L`) before `90` (`XC`) | KILLED (`2 failed`, e.g. `test_93_is_xciii`) | KILLED (`2 failed`, e.g. `test_93_is_xciii`) |
| `mutant_07_flip_cmp_xl.sh` | Flip comparison | `>=` to `>` for `40` (`XL`) | **SURVIVED** (27/27 passed) | **KILLED** (`1 failed`: `test_440_is_cdxl`) |
| `mutant_08_boundary_xl_41.sh` | Change boundary | `40` (`XL`) threshold `40` -> `41` | **SURVIVED** (27/27 passed) | **KILLED** (`1 failed`: `test_440_is_cdxl`) |

## Why the Surviving Mutants Escaped the 27 Tests

In the original 27 canonical test cases:
- The `XL` (`40`) case is only exercised by `48` (`XLVIII`), `49` (`XLIX`), and `141` (`CXLI`), leaving remainders of `48`, `49`, and `41` respectively when `value == 40` is reached. None hits the exact `40` boundary (`num == 40`).
- Similarly, the `CD` (`400`) case only appears once (`402` -> `CDII`) and is never combined with `XL` (`440` -> `CDXL`), `XC` (`490` -> `CDXC`), `IX` (`409` -> `CDIX`), or `IV` (`404` -> `CDIV`).

## Track-Only Test Added

Added `test_440_is_cdxl` to `exercises/practice/roman-numerals/.meta/template.j2` and regenerated `exercises/practice/roman-numerals/roman_numerals.bats` via `bin/generate_tests roman-numerals`:

```bats
test_440_is_cdxl() { # @test
    [[ $BATS_RUN_SKIPPED == "true" ]] || skip
    run bash roman_numerals.sh 440
    assert_success
    assert_output "CDXL"
}
```

With 28 tests:
- `bin/validate_one_exercise exercises/practice/roman-numerals` passes all 28 tests with `.meta/example.sh`.
- `work/R05-T023/run_mutants.sh` kills all 8 mutants (`Killed: 8`, `Survived: 0`), with `test_440_is_cdxl` specifically killing both `mutant_07_flip_cmp_xl.sh` and `mutant_08_boundary_xl_41.sh` (both produce `CDXXXX` instead of `CDXL`).
