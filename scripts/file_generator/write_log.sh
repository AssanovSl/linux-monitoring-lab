#!/bin/bash

function write() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') | $1" >> "$LOG_FILE"
}

function header_log () {
    LOG_FILE="$1/creation_log_$(date +%Y%m%d_%H%M%S).txt"

    echo -e "Script started with parameters:\n"  > "$LOG_FILE"
    echo "absolute path: $1"  >> "$LOG_FILE"
    echo "number of subfolders: $2"  >> "$LOG_FILE" 
    echo "list of English alphabet letters used in folder names: $3" >> "$LOG_FILE"
    echo "number of files in each created folder: $4" >> "$LOG_FILE"
    echo "list of English alphabet letters used in the file name and extension : $5" >> "$LOG_FILE"
    echo -e "file size in kilobytes: $6\n" >> "$LOG_FILE"

    echo "=== Log of created folders and files ===" >> "$LOG_FILE"
}