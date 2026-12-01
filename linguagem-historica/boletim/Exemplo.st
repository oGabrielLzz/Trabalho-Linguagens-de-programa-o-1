| boletim lerNota bonus ajustar ajustadas |
FileStream fileIn: 'Boletim.st'.
(Escola aprovada: 6) printNl.
(Escola aprovada: 6 minimo: 5) printNl.

boletim := Boletim new.
lerNota := ['Calculando argumento' displayNl. 6].
boletim registrar: lerNota value.
('Registradas: ', boletim quantidade printString) displayNl.

bonus := 2.
ajustar := [:nota | nota + bonus].
ajustadas := #(5 7) collect: ajustar.
('Ajustadas: ', ajustadas first printString, ', ', ajustadas last printString) displayNl.

{Regular new. Recuperacao new} do: [:regra |
    ('Aceita 6: ', (regra aceita: 6) printString) displayNl
].
(Escola rotuloNota: (Escola primeiro: #(7 9))) displayNl.
(Escola rotuloNome: (Escola primeiro: #('Ana' 'Bia'))) displayNl.

[boletim registrar: 11] on: Error do: [:erro | erro messageText displayNl].
('Registradas após a falha: ', boletim quantidade printString) displayNl.
