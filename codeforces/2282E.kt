fun main() {
    val t = readln().trim().toInt()

    repeat (t) {
        val params = readln().trim().split(' ')
        val n = params[0].toInt()
        val k = params[1].toLong()
        val a = readln().trim().split(' ').map { it.toLong() }.toLongArray()

        var solved = false
        outer@for (gap in 0..<n) {
            val start = n % (gap + 1)
            var sum = 0L
            for (idx in start..<n step (gap + 1)) {
                sum += a[idx]
                if (sum > k) {
                    continue@outer
                }
            }
            println(gap)
            solved = true
            break
        }
        if (!solved) {
            println(n)
        }
    }
}
