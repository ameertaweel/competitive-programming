fun main() {
    val (n, m) = readln().trim().split(' ').map { it.toInt() }
    val a = readln().trim().split(' ').map { it.toInt() }.toIntArray()
    val b = readln().trim().split(' ').map { it.toInt() }.toIntArray()
    val q = readln().trim().toInt()

    val prefixSum = IntArray(m) { 0 }

    val regionsPrev = (0..<(m - 1))
    val regionsNext = (1..<m)
    val transitions = regionsPrev.zip(regionsNext)

    transitions.forEach { (prev, next) ->
        val (prevA, prevB) = if (a[prev] == 2) Pair(0, b[prev] - 1) else Pair(n - b[prev], n - 1)
        val (nextA, nextB) = if (a[next] == 2) Pair(0, b[next] - 1) else Pair(n - b[next], n - 1)
        val overlap = listOf(
            prevA in nextA..nextB,
            prevB in nextA..nextB,
            nextA in prevA..prevB,
            nextB in prevA..prevB,
        ).any { it }

        prefixSum[next] = prefixSum[prev] + (if (overlap) 0 else 1)
    }

    repeat(q) {
        val (l, r) = readln().trim().split(' ').map { it.toInt() }.map { it.dec() }

        val regions = prefixSum[r] - prefixSum[l] + 1

        println("$regions")
    }
}
