#!/bin/bash

    ScriptDir=$(realpath "$(dirname "$0")") || exit 1

    bash "$ScriptDir/InternalValidNumArgs.sh" 0 "$@" || exit $?

    echo "Basic Usage: ./AskCSV FilePath Command Arg1 ... ArgN. Here's a command list: "
    
    echo "Create Arg1 ... ArgN (Create new entry in the file, assigns ID automatically)."
    echo "Delete ID (Deletes an entry and reassigns IDS for others)."
    echo "Update ID  FieldType FieldValue (Updates an entry's FieldType (HeaderType) with FieldValue)."
    echo "PrintHeader (Prints the header)."
    echo "Print HeaderType Arg1 ... ArgN (Prints all entries with HeaderType (e.g ID) that have HeaderValue (e.g 7) equal to Arg1 ... ArgN, leave empty for the whole column)."
    echo "Sort IDStart IDEnd Arg1 ... ArgN (Sort the entries [IDStart, IDEnd] by value of Arg1, if equal by Arg2 and so on untill ArgN. Args need to be HeaderType)."

    exit 0