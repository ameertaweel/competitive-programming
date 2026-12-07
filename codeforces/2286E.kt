fun main() {
    val s0 = readln()

    val s1 = s0.dropWhile { it != '[' }
    if (s1.isEmpty()) {
        println(-1)
        return
    }

    val s2 = s1
        .drop(1)
        .dropWhile { it != ':' }
    if (s2.isEmpty()) {
        println(-1)
        return
    }

    val s3 = s2.dropLastWhile { it != ']' }
    if (s3.isEmpty()) {
        println(-1)
        return
    }

    val s4 = s3
        .drop(1)
        .dropLastWhile { it != ':' }
    if (s4.isEmpty()) {
        println(-1)
        return
    }

    val s5 = s4.filter { it == '|' }

    println(4 + s5.length)
}
