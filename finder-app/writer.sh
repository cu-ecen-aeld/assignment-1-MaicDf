#!/bin/bash

# Check argument count
if [[ $# -ne 2 ]]; then
    echo "Usage: $0 <writefile> <writestr>" >&2
    exit 1
fi

writefile="$1"
writestr="$2"

mkdir -p "$(dirname "$writefile")" || {
    echo "Error: could not make the directory for ${writefile}" >&2
    exit 2
}

# Try writing to the file
if ! printf "%s\n" "$writestr" > "$writefile"; then
    echo "Error: Could not write to file '$writefile'" >&2
    exit 3
fi

exit 0

