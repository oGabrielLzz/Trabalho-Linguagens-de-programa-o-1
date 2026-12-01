fun main() {
    var saldo = 0
    println("Saldo inicial: $saldo")

    saldo += 100
    println("Depósito de 100. Saldo: $saldo")

    for (saque in listOf(30, 80)) {
        if (saque <= saldo) {
            saldo -= saque
            println("Saque de $saque. Saldo: $saldo")
        } else {
            println("Saque de $saque recusado: saldo insuficiente.")
        }
    }

    println("Saldo final: $saldo")
}
