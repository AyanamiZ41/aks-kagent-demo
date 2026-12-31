#!/bin/bash
# Filter log lines by level: logfilter.sh <LEVEL> [file]
# Outputs lines containing [<LEVEL>]

if [[ $# -lt 1 ]]; then
    echo "Usage: $0 <LEVEL> [file]" >&2
    exit 1
fi

LEVEL="$1"
FILE="${2:-}"

if [[ -n "$FILE" ]]; then
    if [[ ! -f "$FILE" ]]; then
        echo "Error: File not found: $FILE" >&2
        exit 1
    fi
    grep "\[$LEVEL\]" "$FILE"
else
    grep "\[$LEVEL\]"
fi

exit 0
