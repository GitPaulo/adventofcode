# Advent of Code

https://adventofcode.com/

Solutions live in `YEAR/dayNN/NN.<ext>` (see [Languages](#languages)); each year has a README with a leaderboard.

## Setup

```bash
export AOC_SESSION=""  # session cookie (or put it in .env)
make install-hooks     # leaderboard pre-push hook
make inputs            # fetch inputs for YEAR
```

Install the toolchain for each language you use (Go, [rustup](https://rustup.rs) for Rust).

## Usage

`YEAR` defaults to the current event, `DAY` to today, `L` (language) to `go`.

```bash
make new [DAY=01] [L=rust]             # scaffold a day and fetch its input
make run [DAY=01] [L=rust]             # run it (L only if a day has both)
make answer DAY=01 PART=1 ANSWER=1234  # submit
```

## Languages

| `L` | Solution | Shared helpers | Import |
|-----|----------|----------------|--------|
| `go` | `dayNN/NN.go` | [utils/input.go](utils/input.go) | `import "adventofcode/utils"` |
| `rust` | `dayNN/NN.rs` | [utils/lib.rs](utils/lib.rs) | `use aoc::*;` (crates in root `Cargo.toml`) |

To add a language, create `scripts/langs/<lang>/` with:

- `template.<ext>`: stub for new days; `<ext>` is the solution's extension.
- `lang.sh`:
  - `lang_run <day>`: runs the solution from the day folder.
  - `lang_init <day>` (optional): idempotent setup.
  - `LANG_TOOL`/`LANG_INSTALL` (optional): missing-toolchain hint.

See [go](scripts/langs/go/lang.sh) and [rust](scripts/langs/rust/lang.sh).

## Years

- [2025](2025/)
- [2026](2026/)
