#!/bin/bash

opcio1() {
    read -p "Introdueix el nom de l'usuari a crear: " USERNAME

    if id "$USERNAME" &>/dev/null; then
        echo "L'usuari $USERNAME ja existeix."
    else
        sudo useradd -m "$USERNAME"
        echo "Usuari $USERNAME creat."
    fi

    read -p "Introdueix el nom del fitxer a crear: " FILENAME

    if [ ! -f "$FILENAME" ]; then
        touch "$FILENAME"
        echo "Fitxer creat."
    fi

    sudo chown "$USERNAME":"$USERNAME" "$FILENAME"
    echo "Propietari assignat."
}

opcio2() {
    read -p "Usuari existent: " USERNAME

    if id "$USERNAME" &>/dev/null; then
        read -p "Nom del fitxer: " FILENAME
        if [ -f "$FILENAME" ]; then
            sudo chown "$USERNAME":"$USERNAME" "$FILENAME"
            echo "Propietari canviat."
        else
            echo "El fitxer no existeix."
        fi
    else
        echo "L'usuari no existeix."
    fi
}

opcio3() {

    FILE=$(zenity --file-selection --title="Selecciona un fitxer")

    if [ -z "$FILE" ]; then
        zenity --error --text="No s'ha seleccionat cap fitxer"
        return
    fi

    PERMS=$(zenity --list --checklist \
    --title="Selecciona els permisos" \
    --text="Marca els permisos que vols activar" \
    --column="Activar" --column="Permís" \
    FALSE "Propietari - Lectura (r)" \
    FALSE "Propietari - Escriptura (w)" \
    FALSE "Propietari - Execució (x)" \
    FALSE "Grup - Lectura (r)" \
    FALSE "Grup - Escriptura (w)" \
    FALSE "Grup - Execució (x)" \
    FALSE "Altres - Lectura (r)" \
    FALSE "Altres - Escriptura (w)" \
    FALSE "Altres - Execució (x)")

    if [ -z "$PERMS" ]; then
        zenity --error --text="No s'ha seleccionat cap permís"
        return
    fi

    OWNER=0
    GROUP=0
    OTHER=0

    IFS="|" read -ra SELECTED <<< "$PERMS"

    for p in "${SELECTED[@]}"; do
        case "$p" in
            *"Propietari - Lectura"*) OWNER=$((OWNER+4)) ;;
            *"Propietari - Escriptura"*) OWNER=$((OWNER+2)) ;;
            *"Propietari - Execució"*) OWNER=$((OWNER+1)) ;;
            *"Grup - Lectura"*) GROUP=$((GROUP+4)) ;;
            *"Grup - Escriptura"*) GROUP=$((GROUP+2)) ;;
            *"Grup - Execució"*) GROUP=$((GROUP+1)) ;;
            *"Altres - Lectura"*) OTHER=$((OTHER+4)) ;;
            *"Altres - Escriptura"*) OTHER=$((OTHER+2)) ;;
            *"Altres - Execució"*) OTHER=$((OTHER+1)) ;;
        esac
    done

    chmod "$OWNER$GROUP$OTHER" "$FILE"

    zenity --info --text="Permisos canviats a $OWNER$GROUP$OTHER correctament"
}

opcio4() {
    read -p "Nom del procés: " PROC
    PIDS=$(pgrep "$PROC")

    if [ -z "$PIDS" ]; then
        echo "No trobat."
    else
        echo "PID(s):"
        echo "$PIDS"
    fi
}

opcio5() {
    read -p "Nom del programa a matar: " PROC
    sudo pkill "$PROC"
    echo "Procés finalitzat si existia."
}

while true; do
    echo ""
    echo "========= MENÚ ========="
    echo "1. Crear usuari + fitxer"
    echo "2. Assignar propietari existent"
    echo "3. Canviar permisos (Zenity)"
    echo "4. Buscar PID procés"
    echo "5. Matar procés per nom"
    echo "6. Sortir"
    echo "========================"

    read -p "Escull una opció: " OPCIO

    case $OPCIO in
        1) opcio1 ;;
        2) opcio2 ;;
        3) opcio3 ;;
        4) opcio4 ;;
        5) opcio5 ;;
        6) break ;;
        *) echo "Opció no vàlida." ;;
    esac
done