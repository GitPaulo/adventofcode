#!/bin/bash
#
# Scaffold YEAR/dayNN with a solution stub and fetch its input if possible.
# Usage: ./new_day.sh <day>

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

new_year() {
  local -r year_dir="${REPO_ROOT}/${AOC_YEAR}"
  [[ -d "${year_dir}" ]] && return 0

  mkdir -p "${year_dir}"
  cat > "${year_dir}/README.md" <<EOF
# Advent of Code ${AOC_YEAR}

https://adventofcode.com/${AOC_YEAR}/

## Days Completed
EOF
  echo "- [${AOC_YEAR}](${AOC_YEAR}/)" >> "${REPO_ROOT}/README.md"
  echo "Created ${AOC_YEAR}/"
}

main() {
  local day
  day="$(day_int "${1:-${DAY:-}}")"
  local -r dir="$(day_dir "${day}")"
  local -r padded="$(printf '%02d' "${day}")"

  if [[ -e "${dir}/${padded}.go" ]]; then
    echo "${dir#"${REPO_ROOT}/"}/${padded}.go already exists"
  else
    new_year
    mkdir -p "${dir}"
    cat > "${dir}/${padded}.go" <<'EOF'
package main

import (
	"fmt"

	"adventofcode/utils"
)

func solve(lines []string) (int, int) {
	return 0, 0
}

func main() {
	lines := utils.ReadLines("input")
	p1, p2 := solve(lines)
	fmt.Println("Part 1:", p1)
	fmt.Println("Part 2:", p2)
}
EOF
    echo "# Day ${day}" > "${dir}/README.md"
    echo "Created ${dir#"${REPO_ROOT}/"}/${padded}.go"
  fi

  if [[ -n "${AOC_SESSION:-}" && ! -s "${dir}/input" ]]; then
    "${REPO_ROOT}/scripts/fetch_inputs.sh" "${day}" || true
  fi
}

main "$@"
