#!/bin/bash

function removeTabs() (
    # replace any white space with a since space (removes tabs and new lines)
    echo -e $1 | sed -e "s/[[:space:]]\+/ /g"
)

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

# trim new lines addded by readarray
for i in 0 1 2 3
do
    attributes[$i]=`removeTabs "${attributes[$i]}"`
done

# show an edit dialog with the attributes as editable
# save output to file
dialog \
  --backtitle "Electronic Address Book" \
  --title "Edit Record Data" \
  --clear \
  --form "Update Record Attributes" 15 50 4 \
  "Name:"       1 1 "${attributes[0]}" 1 9 40 0 \
  "Address:"    2 1 "${attributes[1]}" 2 9 40 0 \
  "Phone:"      3 1 "${attributes[2]}" 3 9 40 0 \
  "Email:"      4 1 "${attributes[3]}" 4 9 40 0 \
  2>tmpNewEntry.data
  
exitStatus=$?

clear

case $exitStatus in
1 | 255) # ctrl c or ESC
    echo "Record not edited"
    rm tmpNewEntry.data
    exit 0;
esac

#remove blank lines
cat tmpNewEntry.data | grep . > tmpNewEntry

# put user entered data into an array
readarray newData < tmpNewEntry

# trim new lines added by readarray
for i in 0 1 2 3
do
    newData[$i]=`removeTabs "${newData[$i]}"`
done

rm tmpNewEntry
rm tmpNewEntry.data


# leave the first part of the file unchanged
cat addressBook.data | head -n`expr $lineNumber - 1` > addressBook
# place new, edited line
printf "%s\t%s\t%s\t%s\n" "${newData[0]}" "${newData[1]}" "${newData[2]}" "${newData[3]}" >> addressBook
# leave the last part of the file unchanged
cat addressBook.data | tail -n+`expr $lineNumber + 1` >> addressBook


rm addressBook.data

mv addressBook addressBook.data

echo "Record successfully edited"

exit 0