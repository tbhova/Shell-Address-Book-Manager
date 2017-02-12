#!/bin/bash

function removeTabs() (
    # replace any white space with a since space (removes tabs and new lines)
    echo -e $1 | sed -e "s/[[:space:]]\+/ /g"
)

echo "Add record to address book"

echo "Enter Name: "
read name
name=`removeTabs "$name"`


echo "Enter Address: "
read address
address=`removeTabs "$address"`


echo "Enter Phone: "
read phone
phone=`removeTabs "$phone"`

echo "Enter Email: "
read email
email=`removeTabs "$email"`

# append new entry to data file
echo -e "$name\t$address\t$phone\t$email" >> addressBook.data

echo "Record added to address book."