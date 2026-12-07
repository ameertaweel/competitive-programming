import kotlin.math.min

fun main() {
    val n = readln().toInt()
    val a = readln().split(' ').map { it.toInt() }.sorted().toList()

    val minInstability = min(
        instability(a.subList(0, n - 1)),
        instability(a.subList(1, n)),
    )

    println("$minInstability")
}

fun instability(sortedList: List<Int>): Int {
    val min = sortedList.first()
    val max = sortedList.last()
    return max - min
}
