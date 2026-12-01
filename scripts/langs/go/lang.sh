# shellcheck shell=bash disable=SC2034
# Go: YEAR/dayNN/NN.go, helpers in utils/input.go.

LANG_TOOL=go
LANG_INSTALL=https://go.dev/dl/

lang_run() {
  exec go run .
}
