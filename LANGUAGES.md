# Adding a language

Create `scripts/langs/<lang>/` with:

- `template.<ext>`: stub for new days; `<ext>` is the solution's extension.
- `lang.sh`:
  - `lang_run <day>`: runs the solution from the day folder.
  - `lang_init <day>` (optional): idempotent setup.
  - `LANG_TOOL`/`LANG_INSTALL` (optional): missing-toolchain hint.

See [go](scripts/langs/go/lang.sh) and [rust](scripts/langs/rust/lang.sh).
