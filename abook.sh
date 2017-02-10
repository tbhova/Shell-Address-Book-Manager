#!/bin/bash

function help() (
    echo "Help:"
    echo "usage: $(basename "$0") -h"
    echo ""
    
    echo "Search for record by key:"
    echo "usage: $(basename "$0") <key>"
    echo ""
    
    echo "Add a record to the adress book:"
    echo "usage: $(basename "$0") -a"
    echo ""
    
    echo "Select record to remove by key:"
    echo "usage: $(basename "$0") -r <key>"
    echo ""
    
    echo "Select record to edit by key:"
    echo "usage: $(basename "$0") -e <key>"
    echo ""
)

# if file doesn't exist, create it
function checkFile() (
    if ! [ -f ./addressBook.data ]
    then
        echo "name	address	phone	email" > addressBook.data
    fi
)

# unset to ensure the search method works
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

    # increment count to make sure only 1 option is given
    ((count=count+1))
    
    # save option given
    option=$opt
    
    # search key given to edit or remove
    parameter=$OPTARG

done

#if more than one option is given
if [ $count -gt 1 ]
    then
    echo "Please do not input more than 1 option" >&2
    help
    exit 1
fi

# make file
checkFile

# if no option, then search using key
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