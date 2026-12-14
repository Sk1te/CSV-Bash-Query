#!/bin/bash

ScriptDir=$(realpath "$(dirname "$0")") || exit 1

FilePath=$1
shift

bash "$ScriptDir/InternalValidNumArgs.sh" 1 "$@" || exit $?

ID=$1
shift

bash "$ScriptDir/InternalValidID.sh" "$FilePath" "$ID" || exit $?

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