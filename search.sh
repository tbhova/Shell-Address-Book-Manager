#!/bin/bash

# prints line matches using awk
results=`awk -f searchForKey.awk -v awk_key="$1" < addressBook.data`

if [ -z "$results" ]
then
    echo "No records found for key: $1"
else
    echo "$results"
fi