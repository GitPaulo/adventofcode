#!/bin/bash
#
# Shared helpers for Advent of Code scripts. Source, don't execute.
#
# YEAR defaults to the current event: this year in December, last year otherwise.
# DAY accepts "1" or "01".

REPO_ROOT="$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)"

if [[ -z "${AOC_SESSION:-}" && -f "${REPO_ROOT}/.env" ]]; then
  # shellcheck source=/dev/null
  source "${REPO_ROOT}/.env"
fi

default_year() {
  local -r year="$(date +%Y)"
  if [[ "$(date +%m)" == "12" ]]; then echo "${year}"; else echo "$((year - 1))"; fi
}

AOC_YEAR="${YEAR:-$(default_year)}"
if ! [[ "${AOC_YEAR}" =~ ^20[0-9]{2}$ ]] || (( AOC_YEAR < 2015 )); then
  echo "Error: invalid YEAR '${AOC_YEAR}'" >&2
  exit 1
fi
export YEAR="${AOC_YEAR}"

# Prints the day as an unpadded integer, validating 1-25.
day_int() {
  if ! [[ "${1:-}" =~ ^[0-9]{1,2}$ ]] || (( 10#$1 < 1 || 10#$1 > 25 )); then
    echo "Error: invalid DAY '${1:-}'" >&2
    exit 1
  fi
  echo "$((10#$1))"
}

# Prints the solution directory for a validated day, e.g. <root>/2026/day01.
day_dir() {
  printf '%s/%s/day%02d' "${REPO_ROOT}" "${AOC_YEAR}" "$1"
}

require_session() {
  if [[ -z "${AOC_SESSION:-}" ]]; then
    echo "Error: AOC_SESSION not set" >&2
    echo "Set with: export AOC_SESSION=your_session_cookie (or put it in .env)" >&2
    exit 1
  fi
}
