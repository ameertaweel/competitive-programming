import kotlin.math.min

fun main() {
    val t = readln().toInt()

    var buffer = ""

    repeat(t) {
        val (n, k) = readln().trim().split(' ').map { it.toInt() }
        val c = readln().trim().split(' ').map { it.toInt() }.map { it - 1 }.toIntArray()
        val w = readln().trim().split(' ').map { it.toLong() }.toLongArray()

        val stepsToServiceColorFromR = Array(k) { Int.MAX_VALUE }
        val stepsToServiceColorFromL = Array(k) { Int.MAX_VALUE }

        for (t in 0..<n) {
            val idx = t
            val color = c[idx]
            if (t < stepsToServiceColorFromR[color]) {
                stepsToServiceColorFromR[color] = t
            }
        }
        for (t in 0..<n) {
            val idx = (n - t) % n
            val color = c[idx]
            if (t < stepsToServiceColorFromL[color]) {
                stepsToServiceColorFromL[color] = t
            }
        }

        // Key -> Expansion From Left, Expansion From Right, Standing Left/Right
        // Val -> Cost, Unserviced Penalty
        val dpL = Array(n) { LongArray(n) }
        val dpR = Array(n) { LongArray(n) }
        val remaining = Array(n) { LongArray(n) }
        dpR[0][0] = 0
        dpL[0][0] = 0
        remaining[0][0] = w.sum() - w[c[0]]

        var answer = Long.MAX_VALUE

        for (l in 0..<n) {
            for (r in 0..<(n - l)) {
                if (l == 0 && r == 0) continue

                if (r > 0) {
                    val color = c[r]
                    val costR = dpR[r - 1][l]
                    val costL = dpL[r - 1][l]
                    val unserviced = remaining[r - 1][l]
                    val costRNext = min(costR + unserviced, costL + (l + r) * unserviced)
                    val notServiced = stepsToServiceColorFromR[color] == r && stepsToServiceColorFromL[color] > l
                    val unservicedRNext = if (notServiced) unserviced - w[color] else unserviced
                    dpR[r][l] = costRNext
                    remaining[r][l] = unservicedRNext
                }

                if (l > 0) {
                    val color = c[(n - l) % n]
                    val costR = dpR[r][l - 1]
                    val costL = dpL[r][l - 1]
                    val unserviced = remaining[r][l - 1]
                    val costLNext = min(costL + unserviced, costR + (r + l) * unserviced)
                    val notServiced = stepsToServiceColorFromL[color] == l && stepsToServiceColorFromR[color] > r
                    val unservicedLNext = if (notServiced) unserviced - w[color] else unserviced
                    dpL[r][l] = costLNext
                    remaining[r][l] = unservicedLNext
                }

                if (r == 0) {
                    val costL = dpL[0][l]
                    val unserviced = remaining[0][l]
                    val costRNext = costL + l * unserviced
                    dpR[0][l] = costRNext
                    remaining[0][l] = unserviced
                }

                if (l == 0) {
                    val costR = dpR[r][0]
                    val unserviced = remaining[r][0]
                    val costLNext = costR + r * unserviced
                    dpL[r][0] = costLNext
                    remaining[r][0] = unserviced
                }

                if (l + r + 1 == n) {
                    val costR = dpR[r][l]
                    val costL = dpL[r][l]
                    if (costR < answer) {
                        answer = costR
                    }
                    if (costL < answer) {
                        answer = costL
                    }
                    break
                }
            }
        }

        buffer += "$answer\n"
    }

    print(buffer)
}
