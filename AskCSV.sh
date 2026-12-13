#!/bin/bash

if [[ $# -lt 2  && "$1" != "Help" ]]; then
    echo "Not enough arguments. Do ./AskCSV FilePath Command Arg1 ... Argn (Args can be optional, depends on Command) or write ./AskCSV Help." >&2
    exit 1
fi

FilePath=$1
shift

if [ "$FilePath" == "Help" ]; then
    bash AskHelp.sh
    exit $?
fi

bash AskValidate.sh "$FilePath"
if [ "$?" -ne "0" ]; then
    exit $?
fi

Command=$1
shift

case "$Command" in
    Create)
        bash AskCreate.sh "$FilePath" "$@"
        ;;
    Delete)
        bash AskDelete.sh "$FilePath" "$@"
        ;;
    Update)
        bash AskUpdate.sh "$FilePath" "$@"
        ;;
    PrintHeader)
        bash AskPrintHeader.sh "$FilePath"
        ;;
    Print)

        ;;
    Sort)

        ;;
    *)
        echo "Invalid command. Check readme or write ./AskCSV Help for a list of commands." >&2
        exit 1

esac

exit $?