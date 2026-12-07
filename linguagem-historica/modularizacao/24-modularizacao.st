"Topico 24 - Modularizacao:
 Exemplo curto em GNU Smalltalk ilustrando organizacao de comportamento
 em objetos/mensagens e encapsulamento de estado via metodos."

Object subclass: CalculadoraModular [
    | fator |

    CalculadoraModular class >> comFator: umNumero [
        ^self new setFator: umNumero
    ]

    setFator: umNumero [
        fator := umNumero
    ]

    aplicar: umValor [
        ^umValor * fator
    ]
]

| calc resultado |
calc := CalculadoraModular comFator: 3.
resultado := calc aplicar: 7.

Transcript
    show: 'Objeto CalculadoraModular -> total: ';
    print: resultado; cr.