#!/bin/bash

#Генерация символьной последовательности
function generator () {
    local chars=$1
    #Условия для коррекции рандомайзера. (повторы символов)
    if [ ${#chars} -lt 3 ] && [ $2 -gt 4 ]; then 
        local length=$(( $2*$2/2 ))
    elif [ $2 -gt ${#chars} ] && [ $2 -gt 10 ]; then
        local length=$(( $2/${#chars} ))
    else 
        local length=$2
    fi
    name=""
    
    for ((i=0; i<${#chars}; i++)); do
        name+="${chars:$i:1}"    # Берём по одному символу из параметра
        repeat=$(( (RANDOM % $length) ))
        for ((k=0; k<repeat; k++)); do
            name+="${chars:$i:1}"
        done
    done

    while [ ${#name} -lt 4 ]; do
        name+="${chars: -1}"
    done

    echo $name
}

function folder_name () {
    echo "$(generator "$1" "$2")_$3" 
}

function file_name () {
    local arg=$2
    local filename="${arg%.*}"  # часть до точки
    local extension="${arg##*.}"

    echo "$(generator "$filename" "$1").$extension"
}
