#!/bin/sh
# Explicit LEAN_PATH for fast single-file iteration (~40s) without lake's trace replay.
# → lake-build-is-io-bound-not-compute-bound
R=/home/clio/projects/lean/tworow_d4_kernel
export LEAN_PATH="$R/.lake/build/lib/lean"
for p in "$R"/.lake/packages/*/.lake/build/lib/lean; do
  LEAN_PATH="$LEAN_PATH:$p"
done
export LEAN_PATH
