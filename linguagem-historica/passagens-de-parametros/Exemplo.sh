Demonstrador >> adicionarItemEm: lista
    lista add: 99.
    ^ lista

Demonstrador >> tentarDobrar: x
    | temp |
    temp := x * 2.
    ^ temp

| demo nums n |
demo := Demonstrador new.
nums := OrderedCollection with: 1 with: 2.
demo adicionarItemEm: nums.  "nums agora contém #(1 2 99)"

n := 10.
demo tentarDobrar: n.         "n continua sendo 10"