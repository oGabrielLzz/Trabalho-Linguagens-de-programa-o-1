| saldo |
saldo := 0.
('Saldo inicial: ', saldo printString) displayNl.

saldo := saldo + 100.
('Depósito de 100. Saldo: ', saldo printString) displayNl.

#(30 80) do: [:saque |
    (saque <= saldo)
        ifTrue: [
            saldo := saldo - saque.
            ('Saque de ', saque printString, '. Saldo: ', saldo printString) displayNl.
        ]
        ifFalse: [
            ('Saque de ', saque printString, ' recusado: saldo insuficiente.') displayNl.
        ].
].

('Saldo final: ', saldo printString) displayNl.
