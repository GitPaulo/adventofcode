#!/bin/bash
#
# Scaffold YEAR/dayNN with a solution stub and fetch its input if possible.
# Usage: ./new_day.sh <day>   (L=<lang> from scripts/langs picks the language, default go)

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
  local -r lang="${L:-go}"
  load_lang "${lang}"
  local template file
  template="$(lang_template "${lang}")"
  file="$(solution_file "${day}" "${lang}")"
  local -r dir="$(day_dir "${day}")"
  local -r rel="${file#"${REPO_ROOT}/"}"

  if [[ -e "${file}" ]]; then
    echo "${rel} already exists"
  else
    new_year
    mkdir -p "${dir}"
    cp "${template}" "${file}"
    [[ -f "${dir}/README.md" ]] || echo "# Day ${day}" > "${dir}/README.md"
    echo "Created ${rel}"
  fi

  lang_setup "${day}"

  if [[ -n "${AOC_SESSION:-}" && ! -s "${dir}/input" ]]; then
    "${REPO_ROOT}/scripts/fetch_inputs.sh" "${day}" || true
  fi
}

main "$@"
