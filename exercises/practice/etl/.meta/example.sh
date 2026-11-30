#!/usr/bin/env bash

main() {
  local legacy_json="${1:-}"
  if [[ -z "${legacy_json}" ]]; then
    printf '%s\n' "Usage: etl.sh <legacy-json>" >&2
    exit 1
  fi

  jq -Sc '
    to_entries
    | map(
        (.key | tonumber) as $score
        | .value[]
        | { key: ascii_downcase, value: $score }
      )
    | from_entries
  ' <<< "${legacy_json}"
}

main "$@"
