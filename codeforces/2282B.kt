fun main() {
    val q = readln().trim().toInt()

    val subscriptions = mutableMapOf<String, Long>()

    repeat (q) {
        val query = readln().trim().split(' ')

        val t = query[0].toLong()
        val type = query[1]
        val name = query[2]

        if (type == "CHECK") {
            val end = subscriptions.getOrDefault(name, 0)
            println(if (end <= t) "NO" else "YES")
        } else {
            val d = query[3].toLong()
            val end = subscriptions.getOrDefault(name, 0)
            if (end <= t) {
                subscriptions[name] = t + d
            } else {
                subscriptions[name] = end + d
            }
        }
    }
}
