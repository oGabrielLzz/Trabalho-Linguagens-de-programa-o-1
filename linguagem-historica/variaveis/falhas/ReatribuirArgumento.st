"Caso que falha"
"Argumentos de método não podem ser reatribuídos: o compilador rejeita o método, que por isso não chega a existir (o envio seguinte resulta em doesNotUnderstand)."
Object subclass: Turma [
    inscrever: nome [
        nome := nome , ' (inscrita)'.
        ^nome
    ]
]
Eval [ (Turma new inscrever: 'Ana') displayNl ]
