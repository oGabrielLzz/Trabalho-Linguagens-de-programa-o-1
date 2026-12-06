| media notaSuficiente aprovado |

media := (6 + 8) // 2.
notaSuficiente := media >= 7.
aprovado := notaSuficiente and: [80 >= 75].

('Média: ', media printString) displayNl.
('Nota suficiente: ', notaSuficiente printString) displayNl.
('Aprovado considerando a frequência: ', aprovado printString) displayNl.
