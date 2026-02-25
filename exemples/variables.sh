#!/bin/bash

exemple_local() {
    local missatge="Soc una variable local"
    echo "$missatge"
}

missatge="Gerard bujarra"

exemple_local

echo "$missatge"
