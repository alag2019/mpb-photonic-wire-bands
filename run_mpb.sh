#!/bin/bash
# Usage: ./run_mpb.sh chan_wg|strip_holes [param=value ...]
set -e
mkdir -p res; name=$1; shift
mpb "$@" $name.ctl > res/$name.out
grep freqs res/$name.out > res/$name.dat
grep yparity res/$name.out > res/$name-yparity.dat || true
grep zparity res/$name.out > res/$name-zparity.dat || true
echo "res/$name.dat written"
