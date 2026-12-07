"TOPICO 11"

| filaA filaB copiaFila itemAusente |

filaA := OrderedCollection with: 'Resumo'.
filaB := filaA. "ambas as variaveis referenciam a mesma colecao/objeto"

('Mesmo objeto? ', (filaA == filaB) printString) displayNl.

('Tamanho de filaA antes de alterar filaB: ', filaA size printString) displayNl.
filaB add: 'Slides'.
('Tamanho de filaA apos alterar filaB: ', filaA size printString) displayNl.

copiaFila := filaA copy. "Novo objeto"
('Copia e o mesmo objeto? ', (filaA == copiaFila) printString) displayNl.
('Copia tem mesmo conteudo? ', (filaA = copiaFila) printString) displayNl.

copiaFila removeLast.
('Tamanho copiaFila: ', copiaFila size printString, ' | filaA: ', filaA size printString) displayNl.

"Ausencia de valor"
itemAusente := nil.
('itemAusente size: ', itemAusente size printString) displayNl.
itemAusente asUppercase displayNl.
'O script continuou após o erro.' displayNl.

('') displayNl.
('') displayNl.

"TOPICO 13"
| alvo fraca |

alvo := OrderedCollection with: 'Dado temporario'.
fraca := WeakArray with: alvo.
('Antes de soltar referencia forte, fraca isNil? ', (fraca at: 1) isNil printString) displayNl.

alvo := nil.
ObjectMemory globalGarbageCollect.
('Apos soltar referencia e rodar GC, fraca isNil? ', (fraca at: 1) isNil printString) displayNl.