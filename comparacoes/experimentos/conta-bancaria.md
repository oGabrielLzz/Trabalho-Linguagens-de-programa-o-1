# Experimento da conta bancária

Como um programa decide se há saldo suficiente para um saque? Os exemplos começam com saldo zero, depositam 100 e tentam sacar primeiro 30 e depois 80. O primeiro saque deixa 70 na conta. O segundo excede esse saldo e é recusado.

Em [Kotlin](../../linguagem-contemporanea/conta-bancaria/Exemplo.kt), a função `main` guarda o saldo em uma variável local e usa um `if` para decidir se pode descontar o valor. Os prints permitem acompanhar cada etapa. Em [Smalltalk](../../linguagem-historica/conta-bancaria/Exemplo.st), o script percorre os mesmos valores com `do:`, decide com `ifTrue:ifFalse:` e imprime cada resultado com `displayNl`.

Consulte os [comandos de execução](../../README.md#como-executar-os-exemplos).
