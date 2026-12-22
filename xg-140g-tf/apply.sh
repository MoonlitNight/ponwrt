#!/bin/sh
set -eu

cd "$(dirname "$0")/.."

PATCH=xg-140g-tf/xg-140g-tf.patch
FEED_PATCH=xg-140g-tf/airoha-en7572-empty-bob.patch
FEED_DIR=feeds/pon_drivers/airoha-pon-frontends

case "${1:-}" in
--revert)
	if [ -d "$FEED_DIR" ] && git apply -R --check "$FEED_PATCH" 2>/dev/null; then
		git apply -R "$FEED_PATCH"
	fi
	git apply -R "$PATCH"
	;;
--feeds)
	if [ ! -d "$FEED_DIR" ]; then
		echo "$FEED_DIR not found; run scripts/feeds update -a && scripts/feeds install -a first" >&2
		exit 1
	fi
	git apply --check "$FEED_PATCH"
	git apply "$FEED_PATCH"
	;;
"")
	git apply --check "$PATCH"
	git apply "$PATCH"
	;;
*)
	echo "usage: $0 [--feeds|--revert]" >&2
	exit 2
	;;
esac
