#!/usr/bin/env bash

shopt -s extglob

declare -ra COLORS=(
    black brown red orange yellow
    green blue violet grey white
)
declare -ra PREFIXES=("" kilo mega giga)
declare -rA TOLERANCES=(
    [grey]="±0.05%"
    [violet]="±0.1%"
    [blue]="±0.25%"
    [green]="±0.5%"
    [brown]="±1%"
    [red]="±2%"
    [gold]="±5%"
    [silver]="±10%"
)

die() { echo "$*" >&2; exit 1; }

color_value() {
    local color=$1
    local -i i
    for (( i = 0; i < ${#COLORS[@]}; i++ )); do
        if [[ $color == "${COLORS[i]}" ]]; then
            echo "$i"
            return 0
        fi
    done
    return 1
}

tolerance_value() {
    local color=$1
    [[ -n ${TOLERANCES[$color]:-} ]] || return 1
    echo "${TOLERANCES[$color]}"
}

format_resistance() {
    local -i raw=$1
    local -i tier=0 div=1

    if (( raw >= 1000000000 )); then
        tier=3; div=1000000000
    elif (( raw >= 1000000 )); then
        tier=2; div=1000000
    elif (( raw >= 1000 )); then
        tier=1; div=1000
    fi

    local -i whole=$(( raw / div ))
    local -i rem=$(( raw % div ))

    if (( rem == 0 )); then
        echo "${whole} ${PREFIXES[tier]}ohms"
    else
        local -i width=$(( tier * 3 ))
        local frac
        printf -v frac "%0${width}d" "$rem"
        frac=${frac%%+(0)}
        echo "${whole}.${frac} ${PREFIXES[tier]}ohms"
    fi
}

main() {
    case $# in
        1)
            [[ $1 == "black" ]] || die "single band resistor must be black"
            echo "0 ohms"
            ;;
        4)
            local -i a b mult
            local tol
            a=$(color_value "$1") || die "unknown color '$1'"
            b=$(color_value "$2") || die "unknown color '$2'"
            mult=$(color_value "$3") || die "unknown color '$3'"
            tol=$(tolerance_value "$4") || die "unknown tolerance color '$4'"
            local -i raw=$(( 10#${a}${b} * 10 ** mult ))
            echo "$(format_resistance "$raw") $tol"
            ;;
        5)
            local -i a b c mult
            local tol
            a=$(color_value "$1") || die "unknown color '$1'"
            b=$(color_value "$2") || die "unknown color '$2'"
            c=$(color_value "$3") || die "unknown color '$3'"
            mult=$(color_value "$4") || die "unknown color '$4'"
            tol=$(tolerance_value "$5") || die "unknown tolerance color '$5'"
            local -i raw=$(( 10#${a}${b}${c} * 10 ** mult ))
            echo "$(format_resistance "$raw") $tol"
            ;;
        *)
            die "invalid number of bands: $#"
            ;;
    esac
}

main "$@"
