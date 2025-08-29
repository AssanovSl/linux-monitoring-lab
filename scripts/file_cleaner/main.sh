#!/bin/bash

source ./check_input.sh
source ./log_cleaning.sh
source ./date_cleaning.sh
source ./name_cleaning.sh
chmod +x ./*

validate_input "$@"

if [[ -z "$SUDO_USER" ]]; then
    echo -e "Error: Script was run without sudo." >&2
    exit 1
fi

case "$1" in
    1)
        echo "$1 удаление по лог файлу"
        log_cleaning
        ;;
    2)
        echo "$1 удаление по дате и времени создания" 
        date_cleaning
        ;;
    3)
         echo "$1 удаление по маске имени" 
         name_cleaning
        ;;
esac