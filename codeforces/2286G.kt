fun main() {
    val t = readln().trim().toInt()

    repeat (t) {
        val (n, m) = readln().trim().split(' ').map { it.toInt() }

        val graph = mutableMapOf<Int, MutableSet<Int>>()
        repeat(m) {
            val (a, b) = readln().trim().split(' ').map { it.toInt() }
            graph.putIfAbsent(a, mutableSetOf())
            graph.putIfAbsent(b, mutableSetOf())
            graph[a]!!.add(b)
            graph[b]!!.add(a)
        }

        val root = graph.keys.maxBy { graph[it]!!.size }
        val queue = ArrayDeque(listOf(root to true))
        val seen  = hashSetOf(root)
        val inner = hashSetOf<Int>()
        val cover = hashSetOf<Int>()
        while (cover.size < n) {
            val (v, choose) = queue.removeFirst()
            if (choose) {
                inner.add(v)
                cover.add(v)
                cover.addAll(graph[v]!!)
            }
            graph[v]!!.filter { !seen.contains(it) }.forEach {
                queue.addLast(it to !choose)
                seen.add(it)
            }
        }

        if (inner.size * 2 <= n) {
            println(inner.size)
            println(inner.joinToString(" "))
        } else {
            val inner = cover - inner
            println(inner.size)
            println(inner.joinToString(" "))
        }
    }
}
