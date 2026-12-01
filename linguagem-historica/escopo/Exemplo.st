| turma |
turma := 'Computação'.
turma isEmpty ifFalse: [
    | aluno |
    aluno := 'Ana'.
    (aluno, ' estuda na turma de ', turma) displayNl.
].
"Aqui, apenas turma continua visível."
('Turma: ', turma) displayNl.
