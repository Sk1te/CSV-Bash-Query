#!/bin/bash

Expected=$1
shift

if [[ $# -ne $Expected ]]; then
    echo "Invalid number of arguments. Got $#, expected $Expected." >&2
    exit 1
fi

exit 0