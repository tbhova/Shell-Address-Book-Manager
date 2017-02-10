#!/bin/bash

echo select $1

readarray lineNumbers <<< "`awk -f searchForKey.awk -v awk_key="$1" -v awk_lineNumbers=1 < addressBook.data`"
readarray matchingLines <<< "`awk -f searchForKey.awk -v awk_key="$1" < addressBook.data`"
echo $lineNumbers
echo ${lineNumbers[1]}


i=0

menuOptions=() #(1 "Opt1" 2 "Opt2" 3 "O3")
for record in "${matchingLines[@]}"
do
   menuOptions[$i]=`expr $i / 2 + 1`
   i=`expr $i + 1`
   menuOptions[$i]="$record"
   i=`expr $i + 1`
done


exec 3>&1
selection=$(dialog \
  --backtitle "Electronic Address Book" \
  --title "Select a Record" \
  --clear \
  --cancel-label "Exit" \
  --menu "Please select:" 0 0 `expr $i / 2`\
  "${menuOptions[@]}" \
  2>&1 1>&3)
exec 3>&-
  
#clear
  
exit ${lineNumbers[$selection-1]}