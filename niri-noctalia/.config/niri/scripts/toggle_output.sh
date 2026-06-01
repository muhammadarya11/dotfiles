#!/bin/bash
OUTPUT="eDP-1"

# Mengambil status apakah 'logical' bernilai null
IS_DISABLED=$(niri msg --json outputs | jq -r ".[] | select(.name == \"$OUTPUT\") | .logical == null")

if [ "$IS_DISABLED" == "true" ]; then
    niri msg output "$OUTPUT" on
else
    niri msg output "$OUTPUT" off
fi
