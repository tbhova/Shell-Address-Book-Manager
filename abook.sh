#!/bin/bash

function help() {
	echo "Program usage"
	exit 0;
}

unset option
count=0

while getopts ":e:r:ah" opt
	do
	((count=count+1))
	
	option=$opt
	
	case $opt in
	\?)
		echo "Unsupported option: -$OPTARG" >&2
		help
		exit 1
		;;
	:)
		echo "Option -$OPTARG requires an address record key"
		help
		exit 1
		;;
	esac
done

if [ $count -gt 1 ]
	then
	echo "Please do not input more than 1 option"
	help
	exit 1
fi


echo option $option found

#$"./search.sh" arguments