#!/bin/bash

function help() (
	echo "Program usage help function"
)

function checkFile() (
	if ! [ -f ./addressBook.data ]
	then
		echo "name\taddress\tphone\temail" > addressBook.data
	fi
)

unset option
count=0

while getopts ":e:r:ah" opt
	do
	
	
	case $opt in
	\?)
		echo "Unsupported option: -$OPTARG" >&2
		help
		exit 1
		;;
	:)
		echo "Option -$OPTARG requires an address record key" >&2
		help
		exit 1
		;;
	esac
	
	((count=count+1))
	option=$opt
	parameter=$OPTARG
	
done

if [ $count -gt 1 ]
	then
	echo "Please do not input more than 1 option" >&2
	help
	exit 1
fi

checkFile

if [ -z $option ]
then
	if [ $# -eq 1 ]
	then
		$"./search.sh" "$1"
	else
		help
		exit 1
	fi
	exit 0
fi

case $option in
	e)
		$"./edit.sh" "$parameter"
		;;
	r)
		$"./remove.sh" "$parameter"
		;;
	a)
		$"./add.sh"
		;;
	h)
		help
		;;
esac

exit 0