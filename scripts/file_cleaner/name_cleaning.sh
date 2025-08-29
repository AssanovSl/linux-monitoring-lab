#!/bin/bash

function name_cleaning () {
    echo "Введите маску для поиска папок (например: *_170725):"
    read name_pattern

    # Проверка ввода
    if [[ -z "$name_pattern" ]]; then
        echo "ERROR! маска не может быть пустой"
        exit 1
    fi

    echo "Ищем папки по шаблону: $name_pattern"

    find / -type d \
        -not \( -path "/bin*" -prune -o \
                -path "/sbin*" -prune -o \
                -path "/proc*" -prune -o \
                -path "/sys*" -prune -o \
                -path "/dev*" -prune -o \
                -path "/run*" -prune -o \
                -path "/mnt*" -prune -o \
                -path "/media*" -prune \) \
        -name "$name_pattern" \
        -print0 | while IFS= read -r -d '' dir; do
            echo "Найденно и удалено: $dir"
            rm -rf "$dir"
        done
}


