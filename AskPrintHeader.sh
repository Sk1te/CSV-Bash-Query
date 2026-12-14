#!/bin/bash

ScriptDir=$(realpath "$(dirname "$0")") || exit 1

FilePath=$1
shift

bash "$ScriptDir/InternalValidNumArgs.sh" 0 "$@" || exit $?

Header=$(head -n 1 "$FilePath") || exit 1
echo "$Header"

exit 0