#!/usr/bin/env bash

# Find all Pythagorean triplets (a < b < c) with a + b + c = N.
# Using Euclid's formula: 2 * k * m * (m + n) = N => k * m * t = N / 2 (t = m + n).
# Reduces search space from O(N^2) to O(sqrt(N)).

gcd() {
    local x="$1"
    local y="$2"
    local rem
    while (( y != 0 )); do
        rem=$(( x % y ))
        x="${y}"
        y="${rem}"
    done
    gcd_result="${x}"
}

main() {
    local n="$1"
    (( n >= 12 && (n & 1) == 0 )) || return 0

    local half=$(( n / 2 ))
    local m sm t k n_param a b c tmp
    local gcd_result=0
    local -a triplets=()

    for (( m = 2; m * m < half; m++ )); do
        (( half % m == 0 )) || continue
        sm=$(( half / m ))

        for (( t = m + 1 + (m & 1); t < 2 * m; t += 2 )); do
            (( sm % t == 0 )) || continue

            gcd "${m}" "${t}"
            (( gcd_result == 1 )) || continue

            n_param=$(( t - m ))
            k=$(( sm / t ))
            a=$(( k * (m * m - n_param * n_param) ))
            b=$(( k * 2 * m * n_param ))
            c=$(( k * (m * m + n_param * n_param) ))

            if (( a > b )); then
                tmp="${a}"
                a="${b}"
                b="${tmp}"
            fi

            triplets[a]="${a},${b},${c}"
        done
    done

    local triplet
    for triplet in "${triplets[@]}"; do
        printf '%s\n' "${triplet}"
    done
}

main "$@"
