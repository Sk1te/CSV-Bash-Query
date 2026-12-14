#!/bin/bash

ScriptDir=$(realpath "$(dirname "$0")") || exit 1

FilePath=$1
shift

bash "$ScriptDir/InternalValidNumArgs.sh" 3 "$@" || exit $?

ID=$1
shift

bash "$ScriptDir/InternalValidID.sh" "$FilePath" "$ID" || exit $?
bash "$ScriptDir/InternalValidArgs.sh" "$@" || exit $?

FieldType=$1
shift

if [ "$FieldType" == "ID" ]; then
    echo "Invalid FieldType. Users cannot modify IDs with update, use AskIDSwap." >&2
    exit 1
fi

Row=$((ID + 1))
Header=$(head -n 1 "$FilePath") || exit 1
Column=$(echo "$Header" | awk -F"," -v FieldType="$FieldType" '{
                                                                for (i = 1; i <= NF; i++){
                                                                    if ($i == FieldType)
                                                                        print i
                                                                    }
                                                                }') || exit 1

if [[ -z "$Column" ]]; then
    echo "Invalid field. Field $FieldType does not exist." >&2
    exit 1
fi

FieldValue=$1
shift

TempFile=$(mktemp) || exit 1
if awk -F"," -v Row="$Row" -v Column="$Column" -v Value="$FieldValue" '
                                                                        BEGIN { OFS="," }
                                                                        NR == Row { $Column = Value }
                                                                        { print }' "$FilePath" > "$TempFile"; then

    mv "$TempFile" "$FilePath" || { rm "$TempFile"; exit 1; }

else
    rm "$TempFile"
    exit 1
fi

exit 0