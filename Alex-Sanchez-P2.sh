#!/bin/bash

while true; do
    OPCIO=$(zenity --list \
        --title="Menú Principal" \
        --column="Opció" --column="Descripció" \
        1 "Saludar segons l'hora" \
        2 "Mostrar data i hora" \
        3 "Informació del sistema (CPU/RAM/DISC)" \
        4 "Comprovar si existeix un fitxer" \
        5 "Crear una carpeta" \
        6 "Calculadora simple" \
        0 "Sortir" \
        --height=400 --width=500)

    # Si l'usuari tanca la finestra
    if [ $? -ne 0 ]; then
        exit 0
    fi

    case $OPCIO in
        1)
            # Saluda segons l'hora
            HORA=$(date +%H)
            if [ $HORA -lt 12 ]; then
                MISSATGE="Bon dia!"
            elif [ $HORA -lt 20 ]; then
                MISSATGE="Bona tarda!"
            else
                MISSATGE="Bona nit!"
            fi
            zenity --info --title="Salutació" --text="$MISSATGE"
            ;;

        2)
            # Mostra data i hora formatada
            DATA=$(date '+%A, %d de %B de %Y %H:%M:%S')
            zenity --info --title="Data i Hora" --text="$DATA"
            ;;

        3)
            # Informació del sistema
            CPU=$(lscpu | grep "Model name" | awk -F: '{print $2}')
            RAM=$(free -h | awk '/Mem:/ {print $2 " total, " $3 " utilitzada, " $4 " lliure"}')
            DISC=$(df -h / | awk 'NR==2 {print $2 " total, " $3 " utilitzat, " $4 " lliure"}')
            INFO="CPU:$CPU\nRAM: $RAM\nDisc: $DISC"
            zenity --info --title="Informació del Sistema" --text="$INFO"
            ;;

        4)
            # Comprovar si existeix un fitxer
            FITXER=$(zenity --entry --title="Comprovar fitxer" --text="Introdueix la ruta del fitxer:")
            if [ -f "$FITXER" ]; then
                zenity --info --text="El fitxer $FITXER existeix."
            else
                zenity --info --text="El fitxer $FITXER NO existeix."
            fi
            ;;

        5)
            # Crear una carpeta
            CARPETA=$(zenity --entry --title="Crear carpeta" --text="Introdueix la ruta de la carpeta:")
            if [ -d "$CARPETA" ]; then
                zenity --info --text="La carpeta ja existeix."
            else
                mkdir -p "$CARPETA"
                zenity --info --text="Carpeta creada correctament."
            fi
            ;;

        6)
            # Calculadora simple
            NUM1=$(zenity --entry --title="Calculadora" --text="Introdueix el primer número:")
            NUM2=$(zenity --entry --title="Calculadora" --text="Introdueix el segon número:")
            OPERACIO=$(zenity --list --title="Selecciona operació" --column="Operació" "+" "-" "*" "/")
            case $OPERACIO in
                +) RESULTAT=$(echo "$NUM1 + $NUM2" | bc);;
                -) RESULTAT=$(echo "$NUM1 - $NUM2" | bc);;
                \*) RESULTAT=$(echo "$NUM1 * $NUM2" | bc);;
                /) 
                    if [ "$NUM2" == "0" ]; then
                        RESULTAT="Error: Divisió per zero"
                    else
                        RESULTAT=$(echo "scale=2; $NUM1 / $NUM2" | bc)
                    fi
                    ;;
            esac
            zenity --info --title="Resultat" --text="El resultat és: $RESULTAT"
            ;;

        0)
            exit 0
            ;;
    esac
done
