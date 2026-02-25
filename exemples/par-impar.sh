#!/bin/bash

read -p "Digues un numero: " num

es_par(){
    if [ $(( $1 % 2 )) -eq 0 ]; then
        return 0
    else
        return 1
    fi
}

es_par num

if [ $? -eq 0 ]; then
    echo "Es par"
else
    echo "Es impar"
fi
