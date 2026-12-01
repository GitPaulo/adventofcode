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

# Languages are plugins: scripts/langs/<lang>/ holds template.<ext> (the new-day stub,
# whose extension is the solution's) and lang.sh (defines lang_run, optionally lang_init).
LANGS_DIR="${REPO_ROOT}/scripts/langs"
LANGS=()
for _lang_dir in "${LANGS_DIR}"/*/; do
  _lang_dir="${_lang_dir%/}"
  if [[ -f "${_lang_dir}/lang.sh" ]]; then LANGS+=("${_lang_dir##*/}"); fi
done
unset _lang_dir

# Prints the template path for a language, rejecting unsupported ones.
lang_template() {
  local -r lang="${1:-}"
  local templates=()
  if [[ "${lang}" =~ ^[a-z0-9_-]+$ ]]; then
    templates=("${LANGS_DIR}/${lang}"/template.*)
  fi
  if (( ${#templates[@]} != 1 )) || [[ ! -f "${templates[0]}" || ! -f "${LANGS_DIR}/${lang}/lang.sh" ]]; then
    echo "Error: unsupported L '${lang}' (use: ${LANGS[*]})" >&2
    exit 1
  fi
  echo "${templates[0]}"
}

# Prints the solution file extension for a language, e.g. rs.
lang_ext() {
  local template
  template="$(lang_template "$1")" || exit 1
  echo "${template##*.}"
}

# Loads a language's lang.sh into the current shell.
load_lang() {
  lang_template "$1" > /dev/null
  unset -f lang_run lang_init
  # shellcheck disable=SC2034 # read by callers
  LANG_TOOL=""
  # shellcheck disable=SC2034
  LANG_INSTALL=""
  # shellcheck source=/dev/null
  source "${LANGS_DIR}/$1/lang.sh"
  if ! declare -F lang_run > /dev/null; then
    echo "Error: ${LANGS_DIR#"${REPO_ROOT}/"}/$1/lang.sh must define lang_run" >&2
    exit 1
  fi
}

# Runs the loaded language's optional idempotent setup for a validated day.
lang_setup() {
  if declare -F lang_init > /dev/null; then lang_init "$1"; fi
}

# Prints the solution file for a validated day and language, e.g. <root>/2026/day01/01.rs.
solution_file() {
  local ext
  ext="$(lang_ext "$2")" || exit 1
  printf '%s/%02d.%s' "$(day_dir "$1")" "$1" "${ext}"
}

# Prints each language that has a solution file for a validated day, one per line.
solution_langs() {
  local lang file
  for lang in "${LANGS[@]}"; do
    file="$(solution_file "$1" "${lang}")" || exit 1
    if [[ -f "${file}" ]]; then echo "${lang}"; fi
  done
}

require_session() {
  if [[ -z "${AOC_SESSION:-}" ]]; then
    echo "Error: AOC_SESSION not set" >&2
    echo "Set with: export AOC_SESSION=your_session_cookie (or put it in .env)" >&2
    exit 1
  fi
}
