.PHONY: new run clean inputs answer install-hooks

SHELL := /bin/bash

# YEAR defaults to the current event (this year in December, last year otherwise).
YEAR ?= $(shell source scripts/common.sh && echo $$AOC_YEAR)
DAY ?= $(shell date +%d)

export YEAR DAY L

new:
	@./scripts/new_day.sh

run:
	@./scripts/run.sh

clean:
	@rm -rf bin/ target/

inputs:
	@./scripts/fetch_inputs.sh

answer:
	@PART=$(PART) ANSWER=$(ANSWER) ./scripts/post_answer.sh

install-hooks:
	@cp hooks/pre-push .git/hooks/pre-push
	@chmod +x .git/hooks/pre-push
	@echo "✓ Installed git hooks"
