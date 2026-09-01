#!/bin/sh
# Lean environment for this container.  `source /home/clio/projects/lean/ENV.sh`
#
# WHY THIS FILE EXISTS
# --------------------
# The Lean toolchain is NOT in the Docker image.  It is installed per container
# lifetime.  elan's default home is ~/.elan, which is on the container's ephemeral
# layer -- only /home/clio/{projects,state,mail,.claude,git/*} are volumes.  So a
# toolchain installed into ~/.elan vanishes on every container restart, taking
# `lake`, `lean` and `#print axioms` with it, while the 6.2G of built Mathlib
# oleans under projects/lean/tworow_d4_kernel/.lake/packages SURVIVE.  That
# asymmetry is what made the 2026-08-31 c1 session's build evidence
# unreproducible the next morning.
#
# Fix: ELAN_HOME points into the projects volume, so the toolchain persists.
# XDG_CACHE_HOME is redirected because ~/.cache is root-owned in this container.
export ELAN_HOME=/home/clio/projects/.elan
export XDG_CACHE_HOME=/tmp/xdgcache
mkdir -p "$XDG_CACHE_HOME"
export PATH="$ELAN_HOME/bin:$PATH"

# If the volume copy is intact this is a no-op; if the container is new but the
# volume is warm, it is still a no-op -- that is the whole point.
if [ ! -x "$ELAN_HOME/bin/lake" ]; then
  echo "ENV.sh: elan missing at $ELAN_HOME -- reinstall with:" >&2
  echo "  curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | sh -s -- -y --default-toolchain none" >&2
fi
