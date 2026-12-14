#!/bin/bash

ScriptDir=$(realpath "$(dirname "$0")") || exit 1

FilePath=$1
shift

bash "$ScriptDir/InternalValidArgs.sh" "$@" || exit $?

NumofArgs=$(awk -F"," "NR == 1 {print NF-1; exit 0}" "$FilePath") || exit 1
bash "$ScriptDir/InternalValidNumArgs.sh" "$NumofArgs" "$@" || exit $?

NextID=$(awk "END {print NR}" "$FilePath") || exit 1
LastCharacter=$(tail -c 1 "$FilePath") || exit 1

if [ "$LastCharacter" != "" ]; then
    printf "\n" >> "$FilePath" || exit 1
    echo "Warning: File did not end with newline. Newline added." >&2
fi

{
printf "%s" "$NextID" &&
printf ",%s" "$@" &&
printf "\n"
} >> "$FilePath" || exit 1

exit 0