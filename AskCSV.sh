#!/bin/bash

if [[ $# -lt 2  && "$1" != "Help" ]]; then
    echo "Not enough arguments. Do ./AskCSV FilePath Command Arg1 ... Argn (Args can be optional, depends on Command) or write ./AskCSV Help." >&2
    exit 1
fi

FilePath=$1
shift

if [ "$FilePath" == "Help" ]; then

    echo "Basic Usage: ./AskCSV FilePath Command Arg1 ... ArgN. Here's a command list: "
    
    echo "Create Arg1 ... ArgN (Create new entry in the file, assigns ID automatically)."
    echo "Delete ID (Deletes an entry and reassigns IDS for others)."
    echo "Update ID  Arg1 ... ArgN (Updates an entry, needs all spaces even for modifying only 1)."
    echo "PrintHeader (Prints the header)."
    echo "Print HeaderType Arg1 ... ArgN (Prints all entries with HeaderType (e.g ID) that have HeaderValue (e.g 7) equal to Arg1 ... ArgN)."
    echo "Sort IDStart IDEnd Arg1 ... ArgN (Sort the entries [IDStart, IDEnd] by value of Arg1, if equal by Arg2 and so on untill ArgN. Args need to be in the header)."

    exit 0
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

exit 0