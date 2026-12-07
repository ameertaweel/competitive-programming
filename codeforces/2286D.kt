import kotlin.math.min

fun main() {
    val t = readln().toInt()

    repeat(t) {
        val (n, m, k) = readln().split(' ').map { it.toInt() }
        val cardsPerPlayer = n / k
        val jokersForWinner = min(cardsPerPlayer, m)
        val jokersRemaining = m - jokersForWinner
        val jokersPerLoser = (jokersRemaining + (k - 2)) / (k - 1)
        val points = jokersForWinner - jokersPerLoser
        println("$points")
    }
}
