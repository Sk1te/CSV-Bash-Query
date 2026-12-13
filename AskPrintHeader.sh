#!/bin/bash

FilePath=$1
shift

Header=$(head -n 1 "$FilePath") || exit 1
echo "$Header"

exit 0