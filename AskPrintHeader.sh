#!/bin/bash

FilePath=$1
shift

Header=$(head -n 1 "$FilePath")
echo "$Header"

exit 0