fn main() {
    let input = read_all_input();

    let mut iter = input.split_whitespace();

    let t: usize = next(&mut iter);

    for _ in 0..t {
        let n: u64 = next(&mut iter);
        let s: u64 = next(&mut iter);

        let mut min = (n * (n + 1)) / 2;
        let mut first = 1;

        if min > s {
            println!("-1");
            continue;
        }

        let steps = (s - min) / n;

        first += steps;
        min += n * steps;

        let rem = s - min;

        for i in first..(first + n) {
            let idx = i - first;
            if idx >= n - rem {
                print!("{} ", i + 1);
            } else {
                print!("{} ", i);
            }
        }
        println!("");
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
