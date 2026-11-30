#!/usr/bin/env bash

n=$1
factors=()

for p in 2 3; do
    while (( n % p == 0 )); do
        factors+=( "${p}" )
        (( n /= p ))
    done
done

p=5
step=2
while (( p * p <= n )); do
    if (( n % p == 0 )); then
        factors+=( "${p}" )
        (( n /= p ))
    else
        (( p += step ))
        (( step = 6 - step ))
    fi
done

(( n > 1 )) && factors+=( "${n}" )

echo "${factors[*]}"
