"Topico 05 - Identificadores e amarracoes:
 Exemplo curto em GNU Smalltalk mostrando variaveis sem declaracao estatica
 de tipo, recebendo objetos de classes diferentes ao longo da execucao."

| item |
item := 42.
Transcript show: 'Primeiro valor: '; print: item;
           show: ' (classe: '; print: item class; show: ')'; cr.

item := 'quarenta e dois'.
Transcript show: 'Segundo valor: '; show: item;
           show: ' (classe: '; print: item class; show: ')'; cr.