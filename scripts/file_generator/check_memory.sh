#!/bin/bash

function check_memory () {
    local free_memory=$(df -BG / | awk 'NR==2 {print $4}' | tr -d 'G')
    if [ "$free_memory" -le 1 ]; then
        echo "Warning! На диске осталось 1 ГБ или меньше свободного места."
        exit 1
    fi
}