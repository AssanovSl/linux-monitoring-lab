#!/bin/bash

function random_dir () {
    while true; do 
        # Находим дир. исключаем bin/sbin и берем одну рандомную строчку
        # UPD: максимальную вложенность ограничим до 3-х, что сократит время выполнения. Добавим в исключения, примонтированные директории,
        # и исключаем дирриктории виртуальных и временных ФС    
        path=$(find / -maxdepth 3  -type d 2>/dev/null | grep -v -E "/bin/|/sbin/|/proc/|/sys/|/dev/|/run/|/mnt/|/media/" | shuf -n 1)
        # Проверка того что путь сужествует и доступен для записи.
        if [[ -n "$path" && -w "$path" ]]; then
            echo "$path"
            return
        fi
    done
}
