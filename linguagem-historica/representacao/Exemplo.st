"Tópico 08 — Representação dos tipos (GNU Smalltalk 3.2.5)"
"Pergunta: o que acontece quando um inteiro ultrapassa a faixa de SmallInteger?"
| contador fatLaco |
('SmallInteger: de ', SmallInteger smallest printString,
    ' a ', SmallInteger largest printString) displayNl.

"Fronteira equivalente à do Kotlin: 2^31 - 1 + 1 ainda cabe em SmallInteger."
contador := 2147483647 + 1.
('2147483647 + 1 = ', contador printString, ' (', contador class name, ')') displayNl.

"Fronteira do próprio SmallInteger: o resultado muda de classe."
contador := SmallInteger largest + 1.
('SmallInteger largest + 1 = ', contador printString, ' (', contador class name, ')') displayNl.
contador := SmallInteger smallest - 1.
('SmallInteger smallest - 1 = ', contador printString, ' (', contador class name, ')') displayNl.

"Fatorial de 25 através do método da biblioteca e do laço de multiplicações."
('25 factorial = ', 25 factorial printString, ' (', 25 factorial class name, ')') displayNl.
fatLaco := (1 to: 25) inject: 1 into: [:acc :i | acc * i].
('25! pelo laço = ', fatLaco printString, ' (', fatLaco class name, ')') displayNl.
('Os dois resultados coincidem? ', (fatLaco = 25 factorial) printString) displayNl.

"Diagnóstico da implementação: multiplicação que excede SmallInteger."
('(2 raisedTo: 31) * (2 raisedTo: 31) = ', ((2 raisedTo: 31) * (2 raisedTo: 31)) printString) displayNl.
('(2 raisedTo: 32) * (2 raisedTo: 32) = ', ((2 raisedTo: 32) * (2 raisedTo: 32)) printString,
    '  [esperado: ', (1 bitShift: 64) printString, ']') displayNl.
