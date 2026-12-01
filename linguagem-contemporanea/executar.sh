#!/bin/sh
set -eu
case "${1:-exemplo}" in
    exemplo|conta-bancaria) cd /codigo/conta-bancaria ;;
    escopo|expressoes|memoria|modularizacao|tipos) cd "/codigo/$1" ;;
    *) echo 'Use exemplo, escopo, expressoes, memoria, modularizacao ou tipos' >&2; exit 2 ;;
esac
kotlinc ./*.kt -include-runtime -d /tmp/exemplo.jar
exec java -jar /tmp/exemplo.jar
