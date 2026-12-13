#!/bin/bash

FilePath=$1
shift

if [[ $# -ne 1 ]]; then
    echo "Invalid number of arguments. Got $#, expected 1." >&2
    exit 1
fi

ID=$1
shift

if [[ ! "$ID" =~ ^[1-9][0-9]*$ ]]; then
    echo "Invalid ID. ID has to be a positive integer (01 and other invalid forms will not be accepted)" >&2
    exit 1
fi

LastID=$(awk 'END {print NR-1}' "$FilePath") || exit 1
if [[ "$ID" -gt "$LastID" ]]; then
    echo "Invalid ID. Entry does not exist (ID too big)." >&2
    exit 1
fi

Row=$((ID + 1))

set -o pipefail

TempFile=$(mktemp) || exit 1
if sed "${Row}d" "$FilePath" | awk -F"," 'BEGIN{ OFS="," } NR > 1{ $1=NR-1 } {print}' > "$TempFile"; then
    mv "$TempFile" "$FilePath" || { rm "$TempFile"; exit 1; }
else
    rm "$TempFile"
    exit 1
fi

exit 0