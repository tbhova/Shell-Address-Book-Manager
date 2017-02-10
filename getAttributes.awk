#!/bin/awk

# print each of the 4 fields of the record on line number "awk_lineNumber"

BEGIN {
    # tab field separators
    FS="\t";
}

{
    if (NR == awk_lineNumber) {
        printf("%s\n%s\n%s\n%s", $1, $2, $3, $4);
    }
}