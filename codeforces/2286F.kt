import kotlin.math.max
import kotlin.math.min

fun main() {
    val n = readln().toInt()

    var minLargeSide = 0
    var minSmallSide = 0

    repeat(n) {
        val line = readln().split(' ')
        val isType1 = line[0] == "+"
        val side1 = line[1].toInt()
        val side2 = line[2].toInt()

        val largeSide = max(side1, side2)
        val smallSide = min(side1, side2)

        if (isType1) {
            if (largeSide > minLargeSide) {
                minLargeSide = largeSide
            }
            if (smallSide > minSmallSide) {
                minSmallSide = smallSide
            }
        } else {
            if (minLargeSide <= largeSide && minSmallSide <= smallSide) {
                println("YES")
            } else {
                println("NO")
            }
        }
    }
}
