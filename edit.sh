#!/bin/bash

echo edit $1
key=$1

$"./select.sh" "$1"
lineNumber=$?

readarray attributes <<< "`awk -f getAttributes.awk -v awk_lineNumber="$lineNumber" < addressBook.data`"


dialog \
  --backtitle "Electronic Address Book" \
  --title "Edit Record Data" \
  --form "Update Record Attributes" 25 60 4 \
  "Name:"       1 1 "${attributes[0]}" 1 25 25 30 \
  "Address:"    2 1 "${attributes[1]}" 2 25 25 30 \
  "Phone:"      3 1 "${attributes[2]}" 3 25 25 30 \
  "Email:"      4 1 "${attributes[3]}" 4 25 25 30 \
  2>tmpNewEntry.data

cat tmpNewEntry.data | grep . > tmpNewEntry

readarray newData < tmpNewEntry

rm tmpNewEntry
rm tmpNewEntry.data

newLine="${newData[0]}\t${newData[1]}\t${newData[2]}\t${newData[3]}"

cat addressBook.data | head -n`expr $lineNumber - 1` > addressBook
echo -e $newLine >> addressBook
cat addressBook.data | tail -n+`expr $lineNumber + 1` >> addressBook

rm addressBook.data

mv addressBook addressBook.data