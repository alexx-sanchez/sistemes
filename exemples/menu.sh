#!/bin/bash

mostrar_menu() {
    echo "1) Mostrar data"
    echo "2) Mostrar nom"
    echo "3) Sortir"
}

mostrar_menu

read -p "Opció: " opcio

case $opcio in
    1) date;;
    2) who;;
    3) echo "Sortint...";;
    *) echo "Invalid, torna a llegir";;
esac
