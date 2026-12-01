# shellcheck shell=bash disable=SC2034
# Rust: YEAR/dayNN/NN.rs, one [[bin]] per day in the root Cargo.toml, helpers in utils/lib.rs.

LANG_TOOL=cargo
LANG_INSTALL=https://rustup.rs

rust_bin_name() {
  printf 'y%sd%02d' "${AOC_YEAR}" "$1"
}

# Registers NN.rs as a [[bin]] in the root Cargo.toml (idempotent).
lang_init() {
  local -r manifest="${REPO_ROOT}/Cargo.toml"
  local name
  name="$(rust_bin_name "$1")"
  if ! grep -qxF "name = \"${name}\"" "${manifest}"; then
    printf '\n[[bin]]\nname = "%s"\npath = "%s/day%02d/%02d.rs"\n' \
      "${name}" "${AOC_YEAR}" "$1" "$1" >> "${manifest}"
  fi
}

lang_run() {
  exec cargo run --release --quiet --manifest-path "${REPO_ROOT}/Cargo.toml" \
    --bin "$(rust_bin_name "$1")"
}
