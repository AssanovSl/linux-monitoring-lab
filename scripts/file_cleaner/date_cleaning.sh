#!/bin/bash

function validate_datetime() {
    local datetime="$1"

    if ! [[ "$datetime" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}\ [0-9]{2}:[0-9]{2}$ ]]; then
        echo "Ошибка: неверный формат. Используйте YYYY-MM-DD HH:MM"
        return 1
    fi

        # Разбиваем на компоненты
    local year=${datetime:0:4}
    local month=${datetime:5:2}
    local day=${datetime:8:2}
    local hour=${datetime:11:2}
    local minute=${datetime:14:2}

    month=$((10#$month))
    day=$((10#$day))
    hour=$((10#$hour))
    minute=$((10#$minute))
    
    # Проверяем диапазоны
    if (( month < 1 || month > 12 )); then
        echo "Ошибка: месяц должен быть между 01 и 12"
        return 1
    fi
    
    if (( day < 1 || day > 31 )); then
        echo "Ошибка: день должен быть между 01 и 31"
        return 1
    fi
    
    if (( hour < 0 || hour > 23 )); then
        echo "Ошибка: час должен быть между 00 и 23"
        return 1
    fi
    
    if (( minute < 0 || minute > 59 )); then
        echo "Ошибка: минуты должны быть между 00 и 59"
        return 1
    fi
    
    # Проверяем существование даты (например, не 31 февраля)
    if ! date -d "$datetime" >/dev/null 2>&1; then
        echo "Ошибка: некорректная дата (например, 30 февраля или 31 апреля)"
        return 1
    fi
    
    return 0
}

function date_cleaning () {
        echo "Пожалуйста введи, дату и время начала: YYYY-MM-DD HH:MM"
        read time_start
        if ! validate_datetime "$time_start"; then
            exit 1 
        fi
        echo "Пожалуйста введи, дату и время кончания: YYYY-MM-DD HH:MM"
        read time_end
        if ! validate_datetime "$time_end"; then
            exit 1
        fi
        
    start_ts=$(date -d "$time_start" +%s)
    end_ts=$(date -d "$time_end" +%s)

    # Дополнительная проверка, что начальная дата не позже конечной
    if (( start_ts > end_ts )); then
    echo "Ошибка: начальная дата позже конечной"
    exit 1
    fi

    file_name='[a-z]+_[0-9]{6}'
      find / -type d \
        -not \( -path "/bin*" -prune -o \
                -path "/sbin*" -prune -o \
                -path "/proc*" -prune -o \
                -path "/sys*" -prune -o \
                -path "/dev*" -prune -o \
                -path "/run*" -prune -o \
                -path "/mnt*" -prune -o \
                -path "/media*" -prune \) \
        -newerct "$time_start" ! -newerct "$time_end" \
        -print0 | while IFS= read -r -d '' dir; do
            if [[ "$(basename "$dir")" =~ $file_name ]]; then
                echo "Found and deleting: $dir"  # Для отладки
                rm -rf "$dir"
            fi
    done
}
