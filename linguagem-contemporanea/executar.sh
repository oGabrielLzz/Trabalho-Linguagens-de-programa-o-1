#!/bin/sh
set -eu
case "${1:-exemplo}" in
    exemplo|conta-bancaria) cd /codigo/conta-bancaria ;;
    escopo|expressoes|memoria|modularizacao|tipos|representacao|tipos-compostos|strings|variaveis|coleta|comandos|expressoes-comandos|subprogramas|boletim) cd "/codigo/$1" ;;
    *) echo 'Use exemplo, escopo, expressoes, memoria, modularizacao, tipos, representacao, tipos-compostos, strings, variaveis, coleta, comandos, expressoes-comandos, subprogramas ou boletim' >&2; exit 2 ;;
esac
if [ "${1:-}" = boletim ]; then
    kotlinc Boletim.kt -d /tmp/escola.jar
    kotlinc Exemplo.kt -classpath /tmp/escola.jar -include-runtime -d /tmp/cliente.jar
    exec java -cp /tmp/cliente.jar:/tmp/escola.jar ExemploKt
fi
kotlinc ./*.kt -include-runtime -d /tmp/exemplo.jar
exec java -jar /tmp/exemplo.jar
