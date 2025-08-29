#!/bin/bash

source ./check_input.sh
source ./check_memory.sh
source ./name_generate.sh
source ./write_log.sh

chmod +x ./*

validate_input "$@"

#Требование запутсить скрипт с правами. 
if [[ -z "$SUDO_USER" ]]; then
    echo -e "Error: Script was run without sudo." >&2
    exit 1
fi
current_date=$(date '+%d%m%y')

#Проверка свободной памяти. > 1G
check_memory
#Создание родительской дириктории для выполнения. 
mkdir -p "$1"
header_log "$@"

#Основной цикл, создание вложенных папок.
count=1;

while [ "$count" -le "$2" ]; do
    check_memory
    #Цикл выполняется пока не будет создана папка (исключает повторяющиеся генерации имен)
    while true; do
        folder_name=$(folder_name "$3" "$2" "$current_date")
        if mkdir "$1/$folder_name" 2>/dev/null; then
            break
        fi
    done 
    write "CREATED FOLDER   | Path: "$1/$folder_name""
    for (( file_num=1; file_num<=$4; file_num++ )); do

            # Цикл выполняется, генерирует именя пока имя внутри папки не будет уникальным.
            while true; do
            file_name=$(file_name "$4" "$5")
            if [ ! -f "$file_name" ]; then
                fallocate -l ${size}M "$1/$folder_name/$file_name"
            break
            fi
            done 
        write "CREATED FILE     | Path: "$1/$folder_name/$file_name" | Size: ${size}Kb "
    done
    (( count++ ))
done