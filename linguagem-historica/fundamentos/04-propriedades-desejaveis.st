"Topico 04 - Propriedades desejaveis:
 Exemplo curto em GNU Smalltalk mostrando mensagem com palavra-chave
 (ifTrue:ifFalse:) e comportamento dinamico em tempo de execucao."

| valor rotulo |
valor := 10.

"Seletor com palavra-chave indicando o papel de cada bloco"
rotulo := (valor > 5)
    ifTrue: [ 'maior que cinco' ]
    ifFalse: [ 'cinco ou menor' ].

Transcript
    show: 'Valor: '; print: valor;
    show: ' | Classificacao: '; show: rotulo; cr.

"Se descomentar a linha abaixo, o erro de mensagem nao entendida
 ocorre em tempo de execucao (MessageNotUnderstood / doesNotUnderstand):"
"valor metodoInexistente."