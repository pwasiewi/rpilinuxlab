# shellcheck shell=sh
# Hardened image (lynis KRNL-5820): belt-and-braces with limits.d — covers
# shells whose session skipped pam_limits.
ulimit -c 0
