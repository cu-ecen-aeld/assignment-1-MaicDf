#!/bin/bash

if [[ $# -ne 2 ]]; then
	printf "%s\n" "The mandatory number of arguments weren't providede (2)i"
	exit 1
fi

filesdir="$1"
searchstr="$2"

if ! [[ -d ${filesdir} ]]; then
	printf "%s\n" "The file provided is not a directory"
	exit 1
fi

echo "The number of files are $(find ${filesdir} -maxdepth 1 -type f | wc -l) and the number of matching lines are $(grep -r -I -i "${searchstr}" "${filesdir}" | wc -l)"
exit 0
