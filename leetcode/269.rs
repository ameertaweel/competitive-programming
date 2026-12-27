// LeetCode/269 - Alien Dictionary

use std::cmp::Ordering;
use std::collections::{HashMap, HashSet};

impl Solution {
    pub fn foreign_dictionary(words: Vec<String>) -> String {
        let words = words
            .into_iter()
            .map(|w| w.chars().collect::<Vec<_>>())
            .collect::<Vec<_>>();

        let mut before: HashMap<char, Vec<char>> = HashMap::new();

        'outer: for i in 1..words.len() {
            for (&a, &b) in words[i - 1].iter().zip(words[i].iter()) {
                if a != b {
                    if before.get(&a).map(|s| s.contains(&b)).is_some_and(|x| x) {
                        return String::from("");
                    }

                    before.entry(b).or_insert(vec![]).push(a);
                    continue 'outer;
                }
            }
            if words[i - 1].len() > words[i].len() {
                return String::from("");
            }
        }

        for (_, v) in before.iter_mut() {
            v.sort_unstable();
            v.dedup();
        }

        let mut answer = String::new();
        let mut seenPermanent = HashSet::new();
        let mut seenTemporary = HashSet::new();

        for c in words.into_iter().flatten() {
            if !dfs(
                &mut before,
                &mut seenPermanent,
                &mut seenTemporary,
                &mut answer,
                c,
            ) {
                return String::from("");
            }
        }

        return answer;
    }
}

fn dfs(
    before: &mut HashMap<char, Vec<char>>,
    seenPermanent: &mut HashSet<char>,
    seenTemporary: &mut HashSet<char>,
    answer: &mut String,
    c: char,
) -> bool {
    if seenPermanent.contains(&c) {
        return true;
    }
    if seenTemporary.contains(&c) {
        return false;
    }
    seenTemporary.insert(c);
    while let Some(d) = before.entry(c).or_insert(vec![]).pop() {
        if !dfs(before, seenPermanent, seenTemporary, answer, d) {
            return false;
        }
    }
    answer.push(c);
    seenTemporary.remove(&c);
    seenPermanent.insert(c);
    return true;
}
