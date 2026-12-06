#!/bin/bash

PASSWORD="paasword_here"

for file in *.pdf; do
    temp="${file}.tmp.pdf"

    if qpdf --password="$PASSWORD" --decrypt "$file" "$temp"; then
        mv "$temp" "$file"
        echo "Decrypted: $file"
    else
        rm -f "$temp"
        echo "Failed: $file"
    fi
done
