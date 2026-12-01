#!/usr/bin/env bash
# Mutant 05 (change boundary): shift subtractive pair 9 (IX) boundary to 8.

values=( 1000 900 500 400 100 90 50 40 10 8 5 4 1 )
roman=(
    [1000]=M [900]=CM [500]=D [400]=CD
    [100]=C  [90]=XC  [50]=L  [40]=XL
    [10]=X   [8]=IX   [5]=V   [4]=IV
    [1]=I
)
output=""
num=$1
for value in "${values[@]}"; do
    while (( num >= value )); do
        output+=${roman[value]}
        ((num -= value))
    done
done

echo "$output"
