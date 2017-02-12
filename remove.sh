#!/bin/bash

# call select dialog to have user choose a record
$"./select.sh" "$1"

# in-place delete entry at the line number returned by select dialog
sed -i ${?}d ./addressBook.data

echo "Entry successfully removed"