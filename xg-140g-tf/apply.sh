#!/bin/sh
set -eu

cd "$(dirname "$0")/.."

PATCH=xg-140g-tf/xg-140g-tf.patch

if [ "${1:-}" = "--revert" ]; then
	git apply -R "$PATCH"
else
	git apply --check "$PATCH"
	git apply "$PATCH"
fi
