#!/bin/bash

echo "remove $1"

$"./select.sh" "$1"

sed -i ${?}d ./addressBook.data