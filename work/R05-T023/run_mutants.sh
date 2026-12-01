#!/usr/bin/env bash
# Run all mutants in work/R05-T023/mutants/ against roman_numerals.bats in temp copies.

set -o errexit
set -o nounset
set -o pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
repo_root=$(cd -- "${script_dir}/../.." && pwd)
exercise_dir="${repo_root}/exercises/practice/roman-numerals"
mutants_dir="${script_dir}/mutants"

tmpdir=$(mktemp -d)
cleanup() {
    rm -rf "${tmpdir}"
}
trap cleanup EXIT

cp "${exercise_dir}/roman_numerals.bats" "${tmpdir}/roman_numerals.bats"
cp "${exercise_dir}/bats-extra.bash" "${tmpdir}/bats-extra.bash"

run_bats_in_tmp() {
    local src_script=$1
    local output
    cp "${src_script}" "${tmpdir}/roman_numerals.sh"
    if output=$(cd "${tmpdir}" && BATS_RUN_SKIPPED=true bats roman_numerals.bats 2>&1); then
        return 0
    else
        printf '%s\n' "${output}"
        return 1
    fi
}

echo "=== Baseline: .meta/example.sh ==="
if baseline_out=$(cd "${tmpdir}" && cp "${exercise_dir}/.meta/example.sh" "${tmpdir}/roman_numerals.sh" && BATS_RUN_SKIPPED=true bats roman_numerals.bats 2>&1); then
    total_tests=$(printf '%s\n' "${baseline_out}" | grep -c '^ok ')
    echo "PASS (${total_tests} tests passed)"
else
    echo "FAIL: baseline example.sh did not pass!"
    printf '%s\n' "${baseline_out}"
    exit 1
fi

echo ""
echo "=== Mutation Testing Results ==="
total=0
killed=0
survived=0
survived_names=()

for mutant in "${mutants_dir}"/mutant_*.sh; do
    name=$(basename "${mutant}")
    total=$((total + 1))
    if out=$(run_bats_in_tmp "${mutant}"); then
        echo "[SURVIVED] ${name}"
        survived=$((survived + 1))
        survived_names+=("${name}")
    else
        first_fail=$(printf '%s\n' "${out}" | grep '^not ok ' | head -n 1 || true)
        fail_count=$(printf '%s\n' "${out}" | grep -c '^not ok ' || true)
        echo "[KILLED]   ${name} (${fail_count} failed; e.g. ${first_fail})"
        killed=$((killed + 1))
    fi
done

echo ""
echo "=== Summary ==="
echo "Total mutants: ${total}"
echo "Killed:        ${killed}"
echo "Survived:      ${survived}"
if (( survived > 0 )); then
    echo "Surviving mutants: ${survived_names[*]}"
fi
