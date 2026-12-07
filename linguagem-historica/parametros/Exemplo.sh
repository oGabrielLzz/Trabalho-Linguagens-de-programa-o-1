Saudador >> cumprimentar: nome
    ^ self cumprimentar: nome com: 'Olá'

Saudador >> cumprimentar: nome com: saudacao
    ^ saudacao, ', ', nome, '!'

"Chamadas:"
| s |
s := Saudador new.
s cumprimentar: 'Ana'.                 "Retorna: 'Olá, Ana!'"
s cumprimentar: 'Ana' com: 'Bom dia'.  "Retorna: 'Bom dia, Ana!'"