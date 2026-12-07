fun main() {
    val n = readln().toInt()

    repeat(n) {
        val isDiverse = readln()
            .toList()
            .sorted()
            .zipWithNext()
            .all { (a, b) -> b - a == 1 }

        println(if (isDiverse) "YES" else "NO")
    }
}
