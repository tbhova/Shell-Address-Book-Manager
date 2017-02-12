#!/bin/bash

# call select dialog
$"./select.sh" "$1"

# select command above returns the line number
lineNumber=$?

if [ $lineNumber -eq 0 ]
then
    echo "No records were modified"
    exit 0
fi

# get the attributes of the record on the line number into an array
readarray attributes <<< "`awk -f getAttributes.awk -v awk_lineNumber="$lineNumber" < addressBook.data`"

# show an edit dialog with the attributes as editable
# save output to file
dialog \
  --backtitle "Electronic Address Book" \
  --title "Edit Record Data" \
  --form "Update Record Attributes" 15 60 4 \
  "Name:"       1 1 "${attributes[0]}" 1 25 25 30 \
  "Address:"    2 1 "${attributes[1]}" 2 25 25 30 \
  "Phone:"      3 1 "${attributes[2]}" 3 25 25 30 \
  "Email:"      4 1 "${attributes[3]}" 4 25 25 30 \
  2>tmpNewEntry.data
  
exitStatus=$?

case $exitStatus in
1 | 255) # ctrl c or ESC
    echo "Record not editted"
    exit 0;
esac

#remove blank lines
cat tmpNewEntry.data | grep . > tmpNewEntry

# put user entered data into an array
readarray newData < tmpNewEntry

for i in 0 1 2 3
do
    newData[$i]=`echo ${newData[$i]} | tr -d '\n'`
done

rm tmpNewEntry
rm tmpNewEntry.data


# leave the first part of the file unchanged
cat addressBook.data | head -n`expr $lineNumber - 1` > addressBook
# place new, editted line
printf "%s\t%s\t%s\t%s\n" "${newData[0]}" "${newData[1]}" "${newData[2]}" "${newData[3]}" >> addressBook
# leave the last part of the file unchanged
cat addressBook.data | tail -n+`expr $lineNumber + 1` >> addressBook


rm addressBook.data

mv addressBook addressBook.data

echo "Record successfully editted"

exit 0