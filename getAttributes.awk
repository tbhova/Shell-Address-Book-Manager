#!/bin/awk

BEGIN {
	FS="\t";
}

{
    if (NR == awk_lineNumber) {
        printf("%s\n%s\n%s\n%s", $1, $2, $3, $4);
    }
}