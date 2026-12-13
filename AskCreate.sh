#!/bin/bash

FilePath=$1
shift

for Arg in "$@"; do
    if [[ "$Arg" == *,* ]]; then
        echo "Commas not allowed in the fields of the file ($Arg)." >&2
        exit 1
    fi
     if [[ "$Arg" == *\"* ]]; then
        echo "Double quotation not allowed in the fields of the file ($Arg)." >&2
        exit 1
    fi
     if [[ "$Arg" == *$'\n'* ]]; then
        echo "Newline not allowed in the fields of the file ($Arg)." >&2
        exit 1
    fi
done

if [[ -z "$Arg" ]]; then
    echo "Empty fields are not allowed." >&2
    exit 1
fi

NumofArgs=$(awk -F"," "NR == 1 {print NF-1; exit 0}" "$FilePath") || exit 1
if [ "$NumofArgs" -ne "$#" ]; then
    echo "Invalid entry. Got $# arguments, expected $NumofArgs." >&2
    exit 1
fi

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