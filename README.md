# Advent of Code

https://adventofcode.com/

Solutions live in `YEAR/dayNN/NN.go`. Each year folder has its own README with a leaderboard.

## Setup

```bash
export AOC_SESSION="" # AOC session cookie (or put it in .env)
make install-hooks    # Install git hooks
make inputs           # Fetch inputs for existing days of YEAR
```

## Usage

`YEAR` defaults to the current event (this year in December, last year otherwise) and `DAY` defaults to today.

```bash
make new                               # Scaffold today's day and fetch its input
make new DAY=01                        # Scaffold a specific day
make run DAY=01                        # Run a solution
make answer DAY=01 PART=1 ANSWER=1234  # Submit an answer
make run YEAR=2025 DAY=01              # Work on another year
```

## Years

- [2025](2025/)
- [2026](2026/)
