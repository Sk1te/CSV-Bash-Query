#!/bin/bash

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

Header=$(head -n 1 "$FilePath")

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

ID=$(echo "$Header" | cut -d"," -f1)
if [[ "$ID" != "ID" ]]; then
    echo "Invalid file. First column not ID. First column of header is required to be ID." >&2
    exit 1
fi

IDList=$(cut -d"," -f1 "$FilePath")
if echo "$IDList" | awk '{ NR > 1{
                                    if (seen[$0] > 0)
                                        exit 0

                                    seen[$0]++
                                }
                                exit 1
                        }'; then
    echo "Duplicates found in ID column. Please make sure there are no duplicate values in the ID column" >&2
    exit 1
fi

if grep -E "^,|,,|,$" "$FilePath"; then
    echo "Invalid file. Empty column(s) found." >&2
    exit 1
fi

exit 0