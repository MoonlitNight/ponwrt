# Nokia XG-140G-TF out-of-tree patch

This directory carries the Nokia XG-140G-TF device support as a build-time
patch against pbs05/ponwrt. No upstream-tracked file is modified in this
tree, so syncing the upstream is a plain fast-forward:

    git fetch https://github.com/pbs05/ponwrt.git master:refs/remotes/pbs05/master
    git merge --ff-only refs/remotes/pbs05/master

Apply the patch for a build (and undo it afterwards with `--revert`):

    ./xg-140g-tf/apply.sh
    make defconfig
    make -j"$(nproc)"
    ./xg-140g-tf/apply.sh --revert

The build-xg140g-tf.yml workflow applies the same patch before configuring
the build. If upstream changes the context around one of the hunks, refresh
xg-140g-tf.patch (or try `git apply --3way xg-140g-tf/xg-140g-tf.patch`).
