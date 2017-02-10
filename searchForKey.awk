#!/bin/awk -f

# look for the search key in all records in the name, address, and phone fields
# output either a human readable description of each line or just the line number each match occurs on

BEGIN {
    # tab field separators
    FS="\t";
}

{

# ignore the first line (human readable field names)
# use awk's match function to check if the search key matches

if ( (NR != 1) && ((match($1, awk_key) || match ($2, awk_key) || match ($3, awk_key)))) {
    if (awk_lineNumbers == 1) {
        printf("%i\n", NR)

    } else {
        printf("Name: %s\t Address: %s\t Phone Number: %s\t Email: %s\n", $1, $2, $3, $4);
    }
        
}
}