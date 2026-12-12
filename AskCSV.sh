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

if [ ! -f "$FilePath" ]; then
    echo "File does not exist" >&2
    exit 1
fi
if [[ "$FilePath" != *.csv ]]; then
    echo "Invalid file. Use ./AskCSV only on .csv files." >&2
    exit 1
fi

# To Do: Implement checking if the file has correct structure (header, missing columns, invalid data) 

Command=$1
shift

case "$Command" in
    Create)
        bash AskCreate.sh "$FilePath" "$@"
        ;;
    Delete)

        ;;
    Update)

        ;;
    PrintHeader)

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