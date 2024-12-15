#!/bin/bash

IFS=':' read -r -a INPUT <<< "$1"
FILE=${INPUT[0]}
CENTER=${INPUT[1]}

LOW="$((CENTER-25))"
LINESTART="$(( LOW > 0 ? LOW : 0 ))"

bat --color=always --theme=GitHub --paging=never --line-range "$LINESTART:" --highlight-line="$CENTER" -- "$FILE"
