// LeetCode/778 - Swim in Rising Water

const DELTAS: [(isize, isize); 4] = [(-1, 0), (0, -1), (1, 0), (0, 1)];

impl Solution {
    pub fn swim_in_water(grid: Vec<Vec<i32>>) -> i32 {
        let n = grid.len();

        let time_min = grid[0][0];
        let time_max = *grid.iter().flatten().max().unwrap();

        return binary_search_min(time_min, time_max, |t| {
            let mut stack = vec![(0, 0)];
            let mut visited = vec![vec![false; n]; n];
            visited[0][0] = true;

            while let Some((row, col)) = stack.pop() {
                if row == n - 1 && col == n - 1 {
                    return true;
                }

                for &(dr, dc) in &DELTAS {
                    if row == 0 && dr == -1 {
                        continue;
                    }
                    if row == n - 1 && dr == 1 {
                        continue;
                    }
                    if col == 0 && dc == -1 {
                        continue;
                    }
                    if col == n - 1 && dc == 1 {
                        continue;
                    }

                    let (n_row, n_col) = (row as isize + dr, col as isize + dc);
                    let (n_row, n_col) = (n_row as usize, n_col as usize);
                    if visited[n_row][n_col] {
                        continue;
                    }

                    if grid[n_row][n_col] <= t {
                        if n_row == n - 1 && n_col == n - 1 {
                            return true;
                        }
                        stack.push((n_row, n_col));
                        visited[n_row][n_col] = true;
                    }
                }
            }

            return false;
        });
    }

    // Alternative Solution
    // Slower than the main solution
    pub fn swim_in_water_alt(grid: Vec<Vec<i32>>) -> i32 {
        let n = grid.len();

        let mut d = vec![vec![i32::MAX; n]; n];
        let mut m = vec![vec![false; n]; n];

        d[0][0] = grid[0][0];

        for _ in 0..(n * n) {
            let (mut v_row, mut v_col) = (n, n);

            for row in 0..n {
                for col in 0..n {
                    if m[row][col] {
                        continue;
                    }
                    if (v_row, v_col) == (n, n) || d[row][col] < d[v_row][v_col] {
                        v_row = row;
                        v_col = col;
                    }
                }
            }

            if (v_row, v_col) == (n - 1, n - 1) {
                return d[v_row][v_col];
            }

            m[v_row][v_col] = true;

            for &(dr, dc) in &DELTAS {
                if v_row == 0 && dr == -1 {
                    continue;
                }
                if v_row == n - 1 && dr == 1 {
                    continue;
                }
                if v_col == 0 && dc == -1 {
                    continue;
                }
                if v_col == n - 1 && dc == 1 {
                    continue;
                }

                let (n_row, n_col) = (v_row as isize + dr, v_col as isize + dc);
                let (n_row, n_col) = (n_row as usize, n_col as usize);
                if m[n_row][n_col] {
                    continue;
                }
                if grid[n_row][n_col] <= d[v_row][v_col] {
                    d[n_row][n_col] = d[v_row][v_col];
                } else {
                    d[n_row][n_col] = std::cmp::min(d[n_row][n_col], grid[n_row][n_col]);
                }
            }
        }

        return 0;
    }
}

fn binary_search_min<F>(mut l: i32, mut r: i32, check: F) -> i32
where
    F: Fn(i32) -> bool,
{
    while l < r {
        let mid = l + (r - l) / 2;

        if check(mid) {
            r = mid;
        } else {
            l = mid + 1;
        }
    }

    l
}
