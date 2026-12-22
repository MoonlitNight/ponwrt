# Nokia XG-140G-TF out-of-tree patch

This directory carries the Nokia XG-140G-TF device support as a build-time
patch against pbs05/ponwrt. No upstream-tracked file is modified in this
tree, so syncing the upstream is a plain fast-forward:

    git fetch https://github.com/pbs05/ponwrt.git master:refs/remotes/pbs05/master
    git merge --ff-only refs/remotes/pbs05/master

Apply the device support patch before `make defconfig`:

    ./xg-140g-tf/apply.sh
    ./scripts/feeds update -a
    ./scripts/feeds install -a
    ./xg-140g-tf/apply.sh --feeds
    make defconfig
    make -j"$(nproc)"
    ./xg-140g-tf/apply.sh --revert

`--feeds` applies `airoha-en7572-empty-bob.patch` to the pon_drivers feed
source at `feeds/pon_drivers/airoha-pon-frontends/src/airoha-en7572.c`; it
must run after `./scripts/feeds update -a && ./scripts/feeds install -a`.
The patch is the EN7572 empty-BOB fix from pbs05/openwrt-pon-drivers PR #5:
in 10G-EPON mode the driver otherwise runs from the erased A0 calibration
page, writes 0xFF-truncated analog codes (`IAV_CAL=0x1fff`) and reports
`tx_bias_ma 107.07` / `tx_power_dbm -40.00` while the TX DDMI is uncalibrated.

The build-xg140g-tf.yml workflow applies both patches before configuring the
build. If upstream changes the context around one of the hunks, refresh the
patch (or try `git apply --3way xg-140g-tf/xg-140g-tf.patch`).
