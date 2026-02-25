#!/bin/bash

read -p "Introdueix el teu nom: " nom

read -p "Introdueix la teva edat: " edat

echo "El teu nom es: $nom i tens $edat anys"

if [ "$edat" -ge 18 ]; then 
    echo "Eres mayor"
else
    echo "Eres menor"
fi
