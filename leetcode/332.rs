// LeetCode/332 - Reconstruct Itinerary

// Hierholzer's Algorithm For Finding Eulerian Paths

// - Whenever we are at a vertex, if it has no outgoing edges, push to stack.
// - If there are outgoing edges, visit them first (recursive call).
// - The result will be a reversed path (from destination to source).
// - So we have to reverse it before we return.

// Why This Works:

// - Say we have a vertex X with two outgoing edges, one to A and the other to B.
// - We will try visiting A first.
// - If we get back to X again, then we will use B and A will be before B in the
//   resulting path.
// - If we reach a dead-end, and backtrack to X, it means that all edges have
//   been exhaused after the choice of A. This is the only way to backtrack to X.
// - This means that choosing A strands us and there is no path that gets us to
//   X again.

use std::collections::HashMap;

const ZERO: i32 = 'A' as i32;
const BASE: i32 = 26;
const INIT: &str = "JFK";

impl Solution {
    pub fn find_itinerary(tickets: Vec<Vec<String>>) -> Vec<String> {
        let mut graph = HashMap::new();
        for t in &tickets {
            let src = strToInt(&t[0]);
            let dst = strToInt(&t[1]);
            graph.entry(src).or_insert(vec![]).push(dst);
        }
        // Sort outgoing edges in non-increasing.
        // Popping from the vector will yield elements in non-decreasing order.
        for (_, out) in graph.iter_mut() {
            out.sort_unstable();
            out.reverse();
        }

        let mut stack = vec![];

        dfs(&mut graph, &mut stack, strToInt(INIT));

        stack.reverse();

        return stack.iter().map(|&a| intToStr(a)).collect();
    }
}

fn dfs(graph: &mut HashMap<i32, Vec<i32>>, stack: &mut Vec<i32>, current: i32) {
    while let Some(next) = graph.get_mut(&current).and_then(|out| out.pop()) {
        dfs(graph, stack, next);
    }
    stack.push(current);
}

fn strToInt(s: &str) -> i32 {
    let bytes = s.as_bytes();
    let (c0, c1, c2) = (bytes[0], bytes[1], bytes[2]);
    let (c0, c1, c2) = (c0 as i32, c1 as i32, c2 as i32);
    let (c0, c1, c2) = (c0 - ZERO, c1 - ZERO, c2 - ZERO);

    BASE * BASE * c0 + BASE * c1 + c2
}

fn intToStr(i: i32) -> String {
    let (c2, i) = (i % BASE, i / BASE);
    let (c1, i) = (i % BASE, i / BASE);
    let (c0, i) = (i % BASE, i / BASE);
    let (c0, c1, c2) = (c0 + ZERO, c1 + ZERO, c2 + ZERO);
    let (c0, c1, c2) = (c0 as u8, c1 as u8, c2 as u8);
    let (c0, c1, c2) = (c0 as char, c1 as char, c2 as char);
    let mut s = String::with_capacity(3);
    s.push(c0);
    s.push(c1);
    s.push(c2);
    s
}
