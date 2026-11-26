#!/usr/bin/env bash

source common.sh

TODO_NixOS

lockFifo=$TEST_ROOT/scratch.fifo

nix-build gc-scratch-outputs.nix --argstr lockFifo "$lockFifo" -o "$TEST_ROOT/result"

mkfifo "$lockFifo"

nix-build gc-scratch-outputs.nix --argstr lockFifo "$lockFifo" --no-out-link --check &
pid=$!

cat "$lockFifo"

nix-collect-garbage

echo > "$lockFifo"
wait "$pid"

[[ $(cat "$TEST_ROOT/result/hello") = hello ]]
