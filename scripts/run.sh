#!/bin/bash
#
# Run the solution for YEAR/dayNN, detecting its language from the files present.
# Usage: ./run.sh [day]   (set L=<lang> when a day has more than one solution)

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

main() {
  local day
  day="$(day_int "${1:-${DAY:-}}")"
  local -r dir="$(day_dir "${day}")"
  local -r rel="${dir#"${REPO_ROOT}/"}"

  local lang="${L:-}"
  if [[ -n "${lang}" ]]; then
    local file
    file="$(solution_file "${day}" "${lang}")"
    if [[ ! -f "${file}" ]]; then
      echo "Error: ${file#"${REPO_ROOT}/"} not found (create it with: make new DAY=${day} L=${lang})" >&2
      exit 1
    fi
  else
    local langs=()
    mapfile -t langs < <(solution_langs "${day}")
    if (( ${#langs[@]} == 0 )); then
      echo "Error: no solution in ${rel} (create one with: make new DAY=${day} [L=$(IFS='|'; echo "${LANGS[*]}")])" >&2
      exit 1
    fi
    if (( ${#langs[@]} > 1 )); then
      echo "Error: ${rel} has solutions in: ${langs[*]}. Pick one with L=<lang>" >&2
      exit 1
    fi
    lang="${langs[0]}"
  fi

  load_lang "${lang}"
  if [[ -n "${LANG_TOOL}" ]] && ! command -v "${LANG_TOOL}" > /dev/null; then
    echo "Error: ${LANG_TOOL} not found (install: ${LANG_INSTALL:-see ${lang} docs})" >&2
    exit 1
  fi

  cd "${dir}"
  lang_setup "${day}"
  lang_run "${day}"
}

main "$@"
