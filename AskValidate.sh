#!/bin/bash

ScriptDir=$(realpath "$(dirname "$0")") || exit 1

bash "$ScriptDir/InternalValidNumArgs.sh" 1 "$@" || exit $?

FilePath=$1
shift

if [ ! -f "$FilePath" ]; then
    echo "File does not exist" >&2
    exit 1
fi

if [[ "$FilePath" != *.csv ]]; then
    echo "Invalid file. Use ./AskCSV only on .csv files." >&2
    exit 1
fi

Header=$(head -n 1 "$FilePath") || exit 1

if [[ "$Header" == "" ]]; then
    echo "Invalid file. No header was found. Please make sure the header is in the first row of the file." >&2
    exit 1
fi

if echo "$Header" | awk -F"," '{
                                for (i = 1; i <= NF; i++) {
                                    if (seen[$i] > 0)
                                        exit 0

                                    seen[$i]++
                                }
                                exit 1
                            }'; then
    echo "Duplicates found in header. Please make sure there are no duplicated fields in the header" >&2
    exit 1
fi

ID=$(echo "$Header" | cut -d"," -f1) || exit 1
if [[ "$ID" != "ID" ]]; then
    echo "Invalid file. First column not ID. First column of header is required to be ID." >&2
    exit 1
fi

IDList=$(cut -d"," -f1 "$FilePath") || exit 1
if ! echo "$IDList" | awk ' NR > 1{
                                    if ( (NR-1) "" != $0 "")
                                        exit 1
                                }'; then
    echo "Invalid ID. Please make sure the IDs are consecutive integers starting from 1 (01 and other invalid forms will not be accepted) " >&2
    exit 1
fi

if ! awk -F',' ' NR == 1 { columns = NF }
                NR > 1 && NF != columns { exit 1 }' "$FilePath"; then
    echo "Invalid file. Inconsistent number of columns." >&2
    exit 1
fi

if grep -qE "^,|,,|,$" "$FilePath"; then
    echo "Invalid file. Empty column(s) found." >&2
    exit 1
fi

exit 0