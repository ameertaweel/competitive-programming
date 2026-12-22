fn main() {
    let input = read_all_input();

    let mut iter = input.split_whitespace();

    let t: usize = next(&mut iter);

    for _ in 0..t {
        let n: usize = next(&mut iter);
        let k: i32 = next(&mut iter);
        let s: String = next(&mut iter);

        let chars = s.chars().collect::<Vec<_>>();

        let (k, l_idx) = match chars[2..].iter().rposition(|&c| c == 'l') {
            Some(idx) => (k, idx + 2),
            None => (k - 1, n - 1),
        };

        if k < 0 {
            println!("0");
            continue;
        }

        let (made_w, k, w_idx) = match chars[1..l_idx].iter().rposition(|&c| c == 'w') {
            Some(idx) => (false, k, idx + 1),
            None => (true, k - 1, l_idx - 1),
        };

        if k < 0 {
            println!("0");
            continue;
        }

        let ooos = chars[..w_idx].iter().filter(|&&c| c == 'o').count();
        let rest = w_idx - ooos;

        let mut answer = ooos + std::cmp::min(k as usize, rest) + 2;

        let k = if made_w { k + 1 } else { k };

        // Shift both 'w' and 'l'
        if k >= 2 && l_idx < n - 1 {
            let k = k as usize;

            let k = k - 2;
            let w_idx = n - 2;
            let ooos = chars[..w_idx].iter().filter(|&&c| c == 'o').count();
            let rest = w_idx - ooos;

            let new_answer = ooos + std::cmp::min(k, rest) + 2;
            if new_answer > answer {
                answer = new_answer;
            }
        }

        // Shift only 'l'
        if k >= 1 && l_idx < n - 1 {
            let k = k - 1;
            let l_idx = n - 1;
            let (k, w_idx) = match chars[1..l_idx].iter().rposition(|&c| c == 'w') {
                Some(idx) => (k, idx + 1),
                None => (k - 1, l_idx - 1),
            };

            if k >= 0 {
                let ooos = chars[..w_idx].iter().filter(|&&c| c == 'o').count();
                let rest = w_idx - ooos;

                let k = k as usize;
                let new_answer = ooos + std::cmp::min(k, rest) + 2;
                if new_answer > answer {
                    answer = new_answer;
                }
            }
        }

        // Shift only 'w'
        if k >= 1 && l_idx - w_idx > 1 {
            let k = k as usize;
            let k = k - 1;
            let w_idx = l_idx - 1;
            let ooos = chars[..w_idx].iter().filter(|&&c| c == 'o').count();
            let rest = w_idx - ooos;

            let new_answer = ooos + std::cmp::min(k, rest) + 2;
            if new_answer > answer {
                answer = new_answer;
            }
        }

        println!("{}", if answer >= 3 { answer } else { 0 });
    }
}

fn read_all_input() -> String {
    use std::io::Read;

    let mut input = String::new();
    std::io::stdin().read_to_string(&mut input).unwrap();
    input
}

fn next<R, I, S>(iter: &mut I) -> R
where
    R: std::str::FromStr,
    <R as std::str::FromStr>::Err: std::fmt::Debug,
    I: Iterator<Item = S>,
    S: AsRef<str>,
{
    iter.next().unwrap().as_ref().parse().unwrap()
}
