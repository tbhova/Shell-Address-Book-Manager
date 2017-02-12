#!/bin/bash

# call select dialog to have user choose a record
$"./select.sh" "$1"

lineNumber=$?

if [ $lineNumber -eq 0 ]
then
    echo "No record was removed"
else
    # in-place delete entry at the line number returned by select dialog
    sed -i ${lineNumber}d ./addressBook.data

    echo "Record successfully removed"
fi

exit 0