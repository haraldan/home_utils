#!/bin/bash

rootDir=$1
if [ -z "$rootDir" ]
then
    echo "Need to specify root directory."
    exit 1
fi

find $rootDir -type f -iname "*.heic" | while read f
do
    n=$(echo $f | sed 's/.heic/.JPG/I') 

    if [ -f $n ]; then
        echo "Alredy converted. Skipping $f"
        continue
    fi

    echo "Converting $f" 
    heif-convert $f ${f/%.heic/.jpg}; done 
done
