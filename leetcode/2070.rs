impl Solution {
    pub fn maximum_beauty(items: Vec<Vec<i32>>, queries: Vec<i32>) -> Vec<i32> {
        let mut items = items.into_iter().map(|i| (i[0], i[1])).collect::<Vec<_>>();
        items.sort_unstable_by_key(|&(price, beauty)| price);
        let items = items;

        let mut itemsIndex = vec![items[0]];
        for i in 0..items.len() {
            let itemsIndexLen = itemsIndex.len();
            let (priceCurr, beautyCurr) = items[i];
            let (pricePrev, beautyPrev) = itemsIndex[itemsIndexLen - 1];

            if beautyCurr <= beautyPrev {
                continue;
            }

            if priceCurr == pricePrev {
                itemsIndex[itemsIndexLen - 1] = (priceCurr, beautyCurr);
            } else {
                itemsIndex.push((priceCurr, beautyCurr));
            }
        }

        let mut answers = vec![0; queries.len()];
        for i in 0..queries.len() {
            let price = queries[i];
            match itemsIndex.binary_search_by_key(&price, |&(price, beauty)| price) {
                Ok(j) => {
                    let (_, beauty) = itemsIndex[j];
                    answers[i] = beauty;
                }
                Err(j) => {
                    if (j == 0) {
                        answers[i] = 0;
                    } else {
                        let (_, beauty) = itemsIndex[j - 1];
                        answers[i] = beauty;
                    }
                }
            }
        }
        return answers;
    }
}
