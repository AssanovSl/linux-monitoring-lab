#!/bin/bash

function log_cleaning () {
    attempt=1
    while [ $attempt -lt 4 ]; do
        echo "Пожалуйста, введите путь к лог-файлу:"
        read log_file
        if [ -f "$log_file" ]; then
            echo "Вы ввели путь: $log_file"
            break
        else 
            (( attempt++ ))
            if [ $attempt -eq 4 ]; then
                echo "Exit"
                exit 1
            fi
        fi
    done

TOTAL_DIRS=0
DELETED_DIRS=0
FAILED_DELETIONS=0

while IFS= read -r line; do
    # Ищем строки с CREATED FOLDER
    if [[ "$line" == *"CREATED FOLDER"* ]]; then
        ((TOTAL_DIRS++))
        
        # Извлекаем путь к директории
        dir_path=$(echo "$line" | awk -F"Path: " '{print $2}')
        echo "$dir_path"
        
        # Проверяем, что путь не пустой
        if [ -z "$dir_path" ]; then
            echo "ERROR! не удалось извлечь путь из строки: $line"
            ((FAILED_DELETIONS++))
            continue
        fi
        
        # Проверяем существование директории
        if [ -d "$dir_path" ]; then
            if rm -rf "$dir_path"; then
                ((DELETED_DIRS++))
                # echo "  Успешно удалено"
            else
                ((FAILED_DELETIONS++))
            fi
        else
            ((FAILED_DELETIONS++))
        fi
    fi
done < "$log_file"
echo "Обработка завершена."
echo "Всего директорий в логе: $TOTAL_DIRS"
echo "Успешно удалено: $DELETED_DIRS"
echo "Не удалось удалить: $FAILED_DELETIONS"
}