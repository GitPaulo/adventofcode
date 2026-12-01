# Advent of Code

My [Advent of Code](https://adventofcode.com/) solutions, one folder per year. Each year's README tracks its leaderboard.

## Setup

1. Install the toolchain for each language you use: [Go](https://go.dev/dl/), [Rust](https://rustup.rs).
2. Set your session cookie (the `session` cookie from adventofcode.com in your browser):

   ```bash
   export AOC_SESSION=<cookie>  # or put AOC_SESSION=<cookie> in .env
   ```

3. Optionally, install the git hook and fetch inputs:

   ```bash
   make install-hooks  # refresh the year's leaderboard on git push
   make inputs         # download inputs for every existing day
   ```

## Usage

```bash
make new                               # scaffold today's solution and fetch its input
make run                               # run today's solution
make answer DAY=01 PART=1 ANSWER=1234  # submit an answer
```

| Variable | Default | Meaning |
|----------|---------|---------|
| `YEAR` | current event (this year in December, else last year) | puzzle year |
| `DAY` | today | puzzle day, `1` or `01` |
| `L` | `go` | language for `make new`; `make run` detects it from the file, so only pass it if a day is solved in more than one language |

For example, `make new YEAR=2025 DAY=3 L=rust`.

## Languages

Solutions live in `YEAR/dayNN/NN.<ext>` and read their puzzle input from `YEAR/dayNN/input`.

| `L` | Solution file | Shared helpers | Import |
|-----|---------------|----------------|--------|
| `go` | `NN.go` | [utils/input.go](utils/input.go) | `import "adventofcode/utils"` |
| `rust` | `NN.rs` | [utils/lib.rs](utils/lib.rs) | `use aoc::*;` |

Rust days are binaries in the root `Cargo.toml` (added by `make new`); add crates under its `[dependencies]`.

### Adding a language

Create `scripts/langs/<lang>/` with two files; nothing else needs to change:

- `template.<ext>`: the stub copied into new days. Its extension is the solution's (`template.py` → `NN.py`).
- `lang.sh`, which defines:
  - `lang_run <day>` (required): runs the solution; the working directory is the day folder.
  - `lang_init <day>` (optional): setup run before every `make new` and `make run`, so it must be safe to repeat.
  - `LANG_TOOL` / `LANG_INSTALL` (optional): the required command and an install link, shown if it's missing.

See [go](scripts/langs/go/lang.sh) and [rust](scripts/langs/rust/lang.sh) for examples.

## Years

- [2025](2025/)
- [2026](2026/)
