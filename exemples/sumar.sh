#!/bin/bash

sumar() {
    suma=$(( $1 + $2 ))
    echo "$suma"
}

funcion=$(sumar 5 2)

echo "La suma total es $funcion :)"
