#!/bin/bash
#
# Download Advent of Code inputs for YEAR into existing YEAR/dayNN folders.
# Usage: ./fetch_inputs.sh [day]

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

download_day() {
  local -r day="${1}"
  local -r output_dir="$(day_dir "${day}")"
  local -r output_file="${output_dir}/input"

  [[ -d "${output_dir}" ]] || return 0

  local status
  status=$(curl -sS -b "session=${AOC_SESSION}" \
    -w "%{http_code}" \
    -o "${output_file}" \
    "https://adventofcode.com/${AOC_YEAR}/day/${day}/input")

  if [[ "${status}" == "200" ]]; then
    echo "${AOC_YEAR} day ${day}: Downloaded"
  elif [[ "${status}" == "404" ]]; then
    rm -f "${output_file}"
    echo "${AOC_YEAR} day ${day}: Not available yet"
    return 1
  else
    rm -f "${output_file}"
    echo "${AOC_YEAR} day ${day}: Error (HTTP ${status})"
  fi
}

main() {
  require_session

  if [[ $# -eq 0 ]]; then
    for day in {1..25}; do
      download_day "${day}" || break
    done
  else
    local day
    day="$(day_int "${1}")"
    download_day "${day}"
  fi
}

main "$@"
