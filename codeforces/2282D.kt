fun main() {
    val t = readln().toInt()

    var buffer = ""

    repeat(t) {
        val (n, q) = readln().trim().split(' ').map { it.toInt() }

        val swaps = arrayListOf<Pair<Int, Int>>()
        repeat(q) {
            val (a, b) = readln().trim().split(' ').map { it.toInt() }
            swaps.add(a to b)
        }

        val permutationFinal = hashMapOf<Int, Int>()
        for ((a, b) in swaps) {
            applySwap(permutationFinal, a, b)
        }

        if (permutationFinal.size > 2) {
            buffer += "0\n"
            return@repeat
        }

        val permutationCurrent = hashMapOf<Int, Int>()
        var answer = 0
        for (idx in 0..<q) {
            val (a, b) = swaps[idx]
            val aDst = permutationCurrent.getOrDefault(a, a)
            val bDst = permutationCurrent.getOrDefault(b, b)
            if (permutationFinal.containsKey(aDst) && permutationFinal.containsKey(bDst)) {
                answer++
            }
            applySwap(permutationCurrent, a, b)
        }

        buffer += "$answer\n"
    }

    print(buffer)
}

fun applySwap(permutation: HashMap<Int, Int>, a: Int, b: Int) {
    val aDst = permutation.getOrDefault(a, a)
    val bDst = permutation.getOrDefault(b, b)
    permutation[a] = bDst
    permutation[b] = aDst
    if (permutation[a] == a) {
        permutation.remove(a)
    }
    if (permutation[b] == b) {
        permutation.remove(b)
    }
}
