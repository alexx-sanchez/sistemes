#!/bin/bash

fitxer="script.sh"

if [ -f "$fitxer" ]; then
    echo "Existeix - $fitxer :)"
else
    echo "No existeix - $fitxer :("
fi
