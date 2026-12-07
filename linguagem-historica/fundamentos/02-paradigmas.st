"Topico 02 - Paradigmas:
 Exemplo curto em GNU Smalltalk mostrando o modelo centrado em objetos,
 envio de mensagens e blocos de codigo."

| numeros somaQuadradosPares somaPares |
numeros := #(1 2 3 4 5 6).
somaQuadradosPares := 0.
somaPares := 0.

"Controle de fluxo e iteracao via envio de mensagens com blocos"
numeros do: [ :each |
    (each \\ 2) = 0 ifTrue: [
        somaQuadradosPares := somaQuadradosPares + (each * each).
        somaPares := somaPares + each
    ]
].

Transcript
    show: 'Soma dos quadrados dos pares: '; print: somaQuadradosPares; cr;
    show: 'Soma dos pares via bloco: '; print: somaPares; cr.