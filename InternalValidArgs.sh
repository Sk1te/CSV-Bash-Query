#!/bin/bash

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
    if [[ -z "$Arg" ]]; then
        echo "Empty fields are not allowed." >&2
        exit 1
    fi
    if [[ "$Arg" == *$'\n'* || "$Arg" == *$'\r'* ]]; then
        echo "Line breaks are not allowed in fields." >&2
        exit 1
    fi
done

exit 0