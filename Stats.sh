#!/bin/bash
if [ $# -ne 2 ]; then
	echo "Stats need to be one column name ( ex. ./AskCSV.sh produse.csv Stats price )." >&2
	exit 1
fi

pozitie=$(head -n 1 "$1" | tr ',' '\n' | grep -n -x "$2" |  cut -d: -f1)

if [ -z "$pozitie" ]; then
	echo "Column $2 doesn't exist"
	exit 1
fi
val=$(tail -n +2 "$1" | cut -d, -f"$pozitie")

if [ -z "$val" ]; then
	echo "The file has no rows" >&2
	exit 1
fi
echo "$val" | awk -v coloana="$2" '  $0 + 0 != $0 { gresit = 1; exit}
{
	n++
	suma+=$0
	if (n==1 || $0 < min ) min = $0
	if ( n==1 || $0 > max ) max= $0
}
END {
		if (gresit)
	{
		print "Column is not numeric"
		exit 1
	}
	print "Column :" coloana
	print "Count:" n
	print "Min: " min
	print "Max: " max
	print "Avreage: " suma/n
}
'
