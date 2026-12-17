import kotlin.math.abs
import kotlin.math.min

fun main() {
    val t = readln().trim().toInt()

    repeat (t) {
        val (n, a, b) = readln().trim().split(' ').map { it.toInt() }

        val d1 = dist(a, b, 1)
        val dn = dist(a, b, n)
        val dm = dist(a, b, (a + b) / 2)

        println(intArrayOf(d1, dn, dm).max())
    }
}

fun dist(a: Int, b: Int, i: Int) : Int {
    return min(abs(i - a), abs(i - b))
}
