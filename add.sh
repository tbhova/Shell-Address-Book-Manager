#!/bin/bash

function removeTabs() (
    # replace any white space with single space (removes tabs and new lines too)
    echo -e $1 | sed -e "s/[[:space:]]\+/ /g"
)

# show an edit dialog with the attributes as editable
# save output to file
dialog \
  --backtitle "Electronic Address Book" \
  --title "Add New Record to Address Book" \
  --clear \
  --form "Enter Record Attributes" 15 50 4 \
  "Name:"       1 1 "" 1 9 40 0 \
  "Address:"    2 1 "" 2 9 40 0 \
  "Phone:"      3 1 "" 3 9 40 0 \
  "Email:"      4 1 "" 4 9 40 0 \
  2>tmpNewEntry.data
  
exitStatus=$?

clear

case $exitStatus in
1 | 255) # ctrl c or ESC
    echo "No record added"
    rm tmpNewEntry.data
    exit 0;
esac

#remove blank lines
cat tmpNewEntry.data | grep . > tmpNewEntry

# put user entered data into an array
readarray newData < tmpNewEntry

unset isEmpty
# trim new lines added by readarray
for i in 0 1 2 3
do
    newData[$i]=`removeTabs "${newData[$i]}"`
    if ! [ -z "${newData[$i]}" ]
    then
        isEmpty=0
    fi
done

rm tmpNewEntry
rm tmpNewEntry.data

if [ -z "$isEmpty" ]
then
    echo "Empty records cannot be added to the address book"
    exit 0
fi


# append new entry to data file
echo -e "${newData[0]}\t${newData[1]}\t${newData[2]}\t${newData[3]}" >> addressBook.data

echo "Record added to address book."

exit 0