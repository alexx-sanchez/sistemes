#!/bin/bash

# Demanar nom d'usuari
read -p "Introdueix el nom de l'usuari a crear: " USERNAME

# Crear usuari
if id "$USERNAME" &>/dev/null; then
    echo "L'usuari $USERNAME ja existeix."
else
    sudo useradd -m "$USERNAME"
    echo "Usuari $USERNAME creat correctament."
fi

# Demanar nom del fitxer
read -p "Introdueix el nom del fitxer a crear: " FILENAME

# Crear fitxer
if [ -f "$FILENAME" ]; then
    echo "El fitxer $FILENAME ja existeix, pero l'assignarem com a propietari igualment"
else
    touch "$FILENAME"
    echo "Fitxer $FILENAME creat correctament."
fi

# Assignar propietari
sudo chown "$USERNAME":"$USERNAME" "$FILENAME"

echo "El fitxer $FILENAME ara pertany a l'usuari $USERNAME."