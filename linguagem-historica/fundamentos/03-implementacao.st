"Topico 03 - Implementacao:
 Exemplo curto em GNU Smalltalk para demonstrar execucao de script
 via maquina virtual e modelo de objetos/mensagens."

| entrada resultado |
entrada := 10.
resultado := (entrada * 2) + 1.

Transcript
    show: 'Implementacao: GNU Smalltalk VM | Entrada: '; print: entrada;
    show: ' | Resultado: '; print: resultado; cr.