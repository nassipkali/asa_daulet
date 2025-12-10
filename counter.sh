#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: $0 <path>"
    exit 1
fi

PATH_TO_CHECK="$1"

DIR_COUNT=$(find "$PATH_TO_CHECK" -maxdepth 1 -type d | wc -l)
DIR_COUNT=$((DIR_COUNT - 1))

FILE_COUNT=$(find "$PATH_TO_CHECK" -maxdepth 1 -type f | wc -l)

echo "Directories: $DIR_COUNT Files: $FILE_COUNT"

