#!/bin/bash
#
# Post answer to Advent of Code for YEAR
# Usage: ./post_answer.sh <day> <part> <answer>

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

main() {
  require_session

  local day
  day="$(day_int "${1:-${DAY:-}}")"
  local -r part="${2:-${PART:-1}}"
  local -r answer="${3:-${ANSWER:-}}"

  if [[ -z "${answer}" ]]; then
    echo "Error: ANSWER not set" >&2
    exit 1
  fi

  echo "Submitting answer for ${AOC_YEAR} day ${day}, part ${part} with answer ${answer}"

  local response
  response=$(curl -sS -b "session=${AOC_SESSION}" \
    -X POST \
    -d "level=${part}&answer=${answer}" \
    "https://adventofcode.com/${AOC_YEAR}/day/${day}/answer")

  # Extract and display article content
  echo "${response}" | grep "<article>" | sed 's/.*<article>//; s/<\/article>.*//' | sed 's/<[^>]*>//g' | sed 's/\[.*\]//g' || echo "Failed to extract article"
}

main "$@"
