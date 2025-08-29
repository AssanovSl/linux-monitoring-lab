#!/bin/bash

function validate_input() {
    if [ $# -ne 1 ]; then
        echo "Warning! I need 1 arg."
        echo -e "\nYou must specify one of the cleaning methods:"
        echo "1 - By log file"
        echo "2 - By creation date and time"
        echo "3 - By name mask (i.e. characters, underlining and date)."
        exit 1
    elif ! [[ "$1" =~ ^[1-3]$ ]]; then
        echo "Incorrect input"
        exit 1 
    fi
}
