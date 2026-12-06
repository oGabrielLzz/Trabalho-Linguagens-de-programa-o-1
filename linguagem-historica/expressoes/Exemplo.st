| media notaSuficiente aprovado |

media := (6 + 8) // 2.
notaSuficiente := media >= 7.
aprovado := notaSuficiente and: [80 >= 75].

('Média: ', media printString) displayNl.
('Nota suficiente: ', notaSuficiente printString) displayNl.
('Aprovado considerando a frequência: ', aprovado printString) displayNl.

| chamadas |
chamadas := 0.

('2 + 3 * 4 = ', (2 + 3 * 4) printString) displayNl.
('2 + (3 * 4) = ', (2 + (3 * 4)) printString) displayNl.
('7 / 2 = ', (7 / 2) printString) displayNl.
('7 // 2 = ', (7 // 2) printString) displayNl.

false and: [chamadas := chamadas + 1. true].
('Chamadas após false and: ', chamadas printString) displayNl.
true and: [chamadas := chamadas + 1. true].
('Chamadas após true and: ', chamadas printString) displayNl.
