#!/bin/bash

# get line numbers of matches
readarray lineNumbers <<< "`awk -f searchForKey.awk -v awk_key="$1" -v awk_lineNumbers=1 < addressBook.data`"

# get data for matches
readarray matchingLines <<< "`awk -f searchForKey.awk -v awk_key="$1" < addressBook.data`"

function removeTabs() (
    # replace any white space with a since space (removes tabs and new lines)
    echo -e $1 | sed -e "s/[[:space:]]\+/ /g"
)

echo $matchingLines
if [ -z "`removeTabs "$matchingLines"`" ]
then
    dialog \
      --backtitle "Electronic Address Book" \
      --title "No Records Found" \
      --infobox "No Matching Record found for key: $1" 0 0
    exit 0
fi


i=0 # current menuOptions array index
menuOptions=()
for record in "${matchingLines[@]}"
do
   menuOptions[$i]=`expr $i / 2 + 1`
   i=`expr $i + 1`
   menuOptions[$i]="$record"
   i=`expr $i + 1`
done

exec 3>&1 # open fd

# display dialog with matching records as options and save selection
selection=$(dialog \
  --backtitle "Electronic Address Book" \
  --title "Select a Record" \
  --clear \
  --cancel-label "Exit" \
  --menu "Please select:" 0 0 `expr $i / 2`\
  "${menuOptions[@]}" \
  2>&1 1>&3)
  
exitStatus=$?

exec 3>&- # close fd
  
clear

case $exitStatus in
1 | 255) # Cancel or ESC
    exit 0 #invalid line number
    ;;
esac

# subtract 1 to adjust for 0 based indexing
exit ${lineNumbers[$selection-1]}