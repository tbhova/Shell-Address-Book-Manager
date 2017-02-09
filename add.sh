#!/bin/bash

function removeTabs() (
	echo $1
)

echo "Add record to address book"

echo "Enter Name: "

read name
name=`removeTabs "$name"`

echo $name

echo "Enter Address: "
read address
address=`removeTabs "$address"`

echo $address

echo "Enter Phone: "
read phone
phone=`removeTabs "$phone"`

echo $phone

echo "Enter Email: "
read email
email=`removeTabs "$email"`

echo $email

echo "$name	$address	$phone	$email" >> addressBook.data
