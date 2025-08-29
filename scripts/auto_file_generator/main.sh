#!/bin/bash

source ./check_input.sh
source ./check_memory.sh
source ./change_dir.sh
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

check_memory
header_log "$@"

while true; do
    #Бесконечный цикл для создания папок и файлов. Завершается при проверки памяти.
    check_memory
    use_dir=$(random_dir)
    number_dir=$(( RANDOM % 100 ))
    # Цикл создания папок до 100.
    for (( i=1; i<=$number_dir; i++ )); do
        folder_name=$(folder_name "$1" "$number_dir" "$current_date")
        mkdir -p "$use_dir/$folder_name" 2>/dev/null
        write "CREATED FOLDER   | Path: "$use_dir/$folder_name""
        check_memory
        number_file=$(( RANDOM % 30 ))
        for (( k=1; k<=$number_file; k++)); do
            file_name=$(file_name "$number_file" "$2")
            check_memory
            fallocate -l ${size}M "$use_dir/$folder_name/$file_name"
            write "CREATED FILE     | Path: "$use_dir/$folder_name/$file_name" | Size: ${size}Mb "
        done

    done
done