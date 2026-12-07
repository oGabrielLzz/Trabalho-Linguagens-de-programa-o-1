"Tópico 07 — Tipos primitivos (GNU Smalltalk 3.2.5)"
"Mesmo problema do Exemplo.kt: média das notas 7 e 8 de uma aluna"
| nota1 nota2 soma media x aprovada conceito resultado |
nota1 := 7.
nota2 := 8.
soma := nota1 + nota2.
('Soma: ', soma printString, ' (', soma class name, ')') displayNl.

"/ entre inteiros produz o valor exato, gerando uma fração quando a divisão não é exata"
('Soma / 2: ', (soma / 2) printString, ' (', (soma / 2) class name, ')') displayNl.

"// é a divisão inteira, portanto devolve só o quociente "
('Soma // 2: ', (soma // 2) printString, ' (', (soma // 2) class name, ')') displayNl.

"para obter ponto flutuante, a conversão é pedida por mensagem (asFloat)"
media := (soma / 2) asFloat.
('(Soma / 2) asFloat: ', media printString, ' (', media class name, ')') displayNl.

"Ponto flutuante binário: 0.1 + 0.2 não é exatamente 0.3"
x := 0.1 + 0.2.
('0.1 + 0.2 = 0.3? ', (x = 0.3) printString) displayNl.

"Já com fração é diferente, por ser exata, a igualdade é preservada"
('1/10 + (2/10) = (3/10)? ', ((1/10) + (2/10) = (3/10)) printString) displayNl.

"Booleano true e false são objetos das classes True e False."
aprovada := media >= 7.
('Aprovada: ', aprovada printString, ' (', aprovada class name, ')') displayNl.

"Caractere é objeto da classe Character, com código numérico."
conceito := $A.
('Conceito: ', conceito asString, ', código ', conceito value printString,
    ' (', conceito class name, ')') displayNl.

"Operação sem sentido para os tipos, em que o erro aparece só na execução."
resultado := [3 + 'a'] on: Error do: [:e | e return: e class name, ': ', e messageText].
('3 + ''a'' -> ', resultado) displayNl.
