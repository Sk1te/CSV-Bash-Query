#!/bin/bash

ScriptDir=$(realpath "$(dirname "$0")") || exit 1

if [[ $# -lt 2  && "$1" != "Help" ]]; then
    echo "Not enough arguments. Do ./AskCSV FilePath Command Arg1 ... Argn (Args can be optional, depends on Command) or write ./AskCSV Help." >&2
    exit 1
fi

FilePath=$1
shift

if [ "$FilePath" == "Help" ]; then
    bash "$ScriptDir/AskHelp.sh" "$@"
    exit $?
fi

bash "$ScriptDir/AskValidate.sh" "$FilePath" || exit $?

Command=$1
shift

case "$Command" in
    Create)
        bash "$ScriptDir/AskCreate.sh" "$FilePath" "$@" || exit $?
        ;;
    Delete)
        bash "$ScriptDir/AskDelete.sh" "$FilePath" "$@" || exit $?
        ;;
    Update)
        bash "$ScriptDir/AskUpdate.sh" "$FilePath" "$@" || exit $?
        ;;
    PrintHeader)
        bash "$ScriptDir/AskPrintHeader.sh" "$FilePath" "$@" || exit $?
        ;;
    *)
        echo "Invalid command. Check readme or write ./AskCSV Help for a list of commands." >&2
        exit 1

esac

exit 0