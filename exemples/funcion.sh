#!/bin/bash

read -p "Indica el teu nom: " nom

saludar() {

    if [ $# -lt 2 ]; then
        echo "Error, necesitas 2 variables payo"
        return 1
    fi

    echo "Hola, $1, eri $2"
}

saludar "$nom" gai?
