use std::io;

fn read_line(buf: &mut String) {
    buf.clear();
    io::stdin().read_line(buf).unwrap();
}

fn main() {
    let mut buf = String::new();

    read_line(&mut buf);
    let t: usize = buf.trim().parse().unwrap();

    'outer: for _ in 0..t {
        read_line(&mut buf);
        let s: Vec<char> = buf.trim().chars().collect();

        let mut answer = 1 as u128;

        for &c in s.iter().rev() {
            if c == 'L' {
                if answer == 1 {
                    println!("-1");
                    continue 'outer;
                }
                answer += 1;
            } else {
                answer += answer + 1;
            }
        }

        println!("{}", answer);
    }
}
