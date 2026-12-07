| nota registrada situacao pontos |

nota := 6.
registrada := (nota := nota + 1).
situacao := (registrada >= 7) ifTrue: ['aprovada'] ifFalse: ['em recuperação'].

pontos := [
    | bonus |
    bonus := 2.
    registrada + bonus
] value.

('Nota registrada: ', registrada printString) displayNl.
('Situação: ', situacao) displayNl.
('Pontos com bônus: ', pontos printString) displayNl.

('ifTrue: sem else: ', (false ifTrue: ['x']) printString) displayNl.