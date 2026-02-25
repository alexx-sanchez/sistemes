#!/bin/bash

FITXER="info.txt"

# 1. Comprovar si existeix el fitxer
if [ ! -f "$FITXER" ]; then
    echo "El fitxer $FITXER no existeix. Creant-lo..."
    touch "$FITXER"
else
    echo "El fitxer $FITXER ja existeix. S'afegirà informació al final."
    echo "" >> "$FITXER"
fi

# Capçalera de l'informe
echo "==========================================" >> "$FITXER"
echo "INFORME DEL SISTEMA" >> "$FITXER"
echo "Generat el: $(date '+%d/%m/%Y %H:%M:%S')" >> "$FITXER"
echo "==========================================" >> "$FITXER"
echo "" >> "$FITXER"

# Funcions per recollir informació
info_sistema() {
    echo "---- INFORMACIÓ DEL SISTEMA ----" >> "$FITXER"
    echo "Usuari: $(whoami)" >> "$FITXER"
    echo "Nom de l'equip: $(hostname)" >> "$FITXER"
    echo "Kernel: $(uname -r)" >> "$FITXER"
    echo "" >> "$FITXER"
}

info_disc_memoria() {
    echo "---- DISC I MEMÒRIA ----" >> "$FITXER"
    echo "Ús de disc:" >> "$FITXER"
    df -h >> "$FITXER"
    echo "" >> "$FITXER"
    echo "Ús de memòria:" >> "$FITXER"
    free -h >> "$FITXER"
    echo "" >> "$FITXER"
}

# Mostrar menú
echo "Quina informació vols veure?"
echo "a) Informació bàsica del sistema"
echo "b) Informació de disc i memòria"
echo "c) Informe complet"
read -p "Opció: " OPCIO

# Opció escollida
case $OPCIO in
    a|A)
        info_sistema;;
    b|B)
        info_disc_memoria;;
    c|C)
        info_sistema
        info_disc_memoria;;
    *)
        echo "Opció no vàlida. Sortint..."
        exit 1;;
esac

# Tancament de l'informe
echo "Fins aquí l'informe. Adeu siau!" >> "$FITXER"
echo "" >> "$FITXER"

# Missatge final
echo "Fitxer generat correctament: $FITXER"
