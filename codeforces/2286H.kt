fun main() {
    val (n, k) = readln().split(' ').map { it.toLong() }

    val minProblems = (k * (k + 1L)) / 2L
    if (minProblems > n) {
        println("NO")
        return
    }

    var totalProblems = minProblems
    val answer = LongArray(k.toInt())

    (0..<k.toInt()).forEach {
        val last = if (it == 0) 0L else answer[it - 1]
        val multiplier = k - it
        val extra = if (totalProblems == n) 0L else ((n - totalProblems) / multiplier)
        val limitedExtra = if (it > 0 && extra > last - 1) last - 1 else extra
        totalProblems += limitedExtra * multiplier
        answer[it] = last + 1L + limitedExtra
    }

    if (totalProblems != n) {
        println("NO")
        return
    }

    println("YES")
    println(answer.joinToString(" "))
}
