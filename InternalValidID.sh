#!/bin/bash

FilePath=$1
shift 

ID=$1
shift

if [[ ! "$ID" =~ ^[1-9][0-9]*$ ]]; then
    echo "Invalid ID. ID has to be a positive integer (01 and other invalid forms will not be accepted)" >&2
    exit 1
fi

LastID=$(awk 'END {print NR-1}' "$FilePath") || exit 1
if [[ "$ID" -gt "$LastID" || "$ID" -lt "1"  ]]; then
    echo "Invalid ID. Entry does not exist (ID: $ID not in range [1, $LastID])." >&2
    exit 1
fi

exit 0