fn main() {
    let input = read_all_input();

    let mut iter = input.split_whitespace();

    let t: usize = next(&mut iter);

    for _ in 0..t {
        let n: usize = next(&mut iter);
        let a: Vec<i32> = take(&mut iter, n).collect();

        let mut max_val = a[0];
        let mut max_idx = 0;

        if a[n - 1] > a[0] {
            max_val = a[n - 1];
            max_idx = n - 1;
        }

        for i in 0..n {
            if a[i] > max_val {
                max_val = a[i];
                max_idx = i;
            }
        }

        if max_idx == 0 || max_idx == n - 1 {
            println!("{}", max_val - 1);
        } else {
            println!("{}", max_val - 2);
        }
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

fn take<'a, R, I, S>(iter: &'a mut I, n: usize) -> impl Iterator<Item = R> + 'a
where
    R: std::str::FromStr,
    <R as std::str::FromStr>::Err: std::fmt::Debug,
    I: Iterator<Item = S>,
    S: AsRef<str>,
{
    iter.take(n).map(|s| s.as_ref().parse().unwrap())
}
