Matematica >> fatorialDe: n
    n <= 1 ifTrue: [ ^ 1 ].
    ^ n * (self fatorialDe: n - 1)

Matematica >> maximoEntre: a e: b
    a > b
        ifTrue: [ ^ a ]
        ifFalse: [ ^ b ]

| calc resFat resMax |
calc := Matematica new.
resFat := calc fatorialDe: 5.
resMax := calc maximoEntre: 10 e: 25.