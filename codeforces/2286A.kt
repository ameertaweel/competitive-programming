fun main() {
    val t = readln().toInt()

    repeat(t) {
        val (h, m) = readln().split(' ').map { it.toInt() }
        val minsPassed = h * 60 + m
        val minsTotal = 24 * 60
        val minsRemaining = minsTotal - minsPassed
        println(minsRemaining)
    }
}
