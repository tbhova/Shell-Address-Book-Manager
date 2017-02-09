#!/bin/awk -f

BEGIN {
	FS="\t";
}

{
if (match($1, awk_key) || match ($2, awk_key) || match ($3, awk_key)) {
	printf("Name: %s\t Address: %s\t Phone Number: %s\t Email: %s", $1, $2, $3, $4); print "";
}
}