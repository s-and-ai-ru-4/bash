#!/usr/bin/env bash

error() {
  printf '%s\n' "Invalid input"
  exit 1
}

check_args() {
  # Validate the arguments: exactly one uppercase letter.
  [[ -z "${1:-}" || ${#1} -ne 1 || $# -ne 1 || $1 != "${1//[![:upper:]]/}" ]] && error
}

pad() {
  local padding="$1"
  local x=1
  while (( x <= padding )); do
    printf ' '
    (( x++ ))
  done
}

line_a() {
  # Print the first or last line.
  local padding=$(( line_width / 2 ))
  pad "${padding}"
  printf 'A'
  pad "${padding}"
  printf '\n'
}

up_to_max() {
  local level=2
  local int_padding=1
  local ext_padding=$(( line_width / 2 - 1 ))
  local letter
  while (( level <= max_level )); do
    letter="${from_idx_map[${level}]}"
    pad "${ext_padding}"
    printf '%s' "${letter}"
    pad "${int_padding}"
    printf '%s' "${letter}"
    pad "${ext_padding}"
    printf '\n'
    (( level++ ))
    (( ext_padding-- ))
    int_padding=$(( int_padding + 2 ))
  done
}

down_to_last() {
  # Print the bottom of the diamond.
  local level=$(( max_level - 1 ))
  local ext_padding=1
  local int_padding=$(( line_width - 4 ))
  local letter
  while (( level >= 2 )); do
    letter="${from_idx_map[${level}]}"
    pad "${ext_padding}"
    printf '%s' "${letter}"
    pad "${int_padding}"
    printf '%s' "${letter}"
    pad "${ext_padding}"
    printf '\n'
    (( level-- ))
    (( ext_padding++ ))
    int_padding=$(( int_padding - 2 ))
  done
}

main() {
  check_args "$@"

  readonly LETTER="$1"

  # In order not to print two A's.
  if [[ "${LETTER}" == 'A' ]]; then
    printf '%s\n' "A"
    exit 0
  fi

  # Build letter <-> index maps.
  declare -A to_idx_map from_idx_map
  local i=1
  local letter
  for letter in {A..Z}; do
    to_idx_map[${letter}]="${i}"
    from_idx_map[${i}]="${letter}"
    (( i++ ))
  done

  readonly max_level="${to_idx_map[${LETTER}]}"
  readonly line_width=$(( max_level * 2 - 1 ))

  line_a
  up_to_max
  down_to_last
  line_a
}

main "$@"
