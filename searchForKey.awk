#!/bin/awk -f

BEGIN {
	FS="\t";
}

{
if ( (NR != 1) && (match($1, awk_key) || match ($2, awk_key) || match ($3, awk_key))) {
        if (awk_lineNumbers == 1) {
            printf("%i\n", NR-1)
        } else {
            printf("Name: %s\t Address: %s\t Phone Number: %s\t Email: %s\n", $1, $2, $3, $4);
        }
        
}
}