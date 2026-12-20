import std;
import publish_index from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let c0s: const u8[2]  = [65, 49]; // 'A', '1'
    let c1s: const u8[4]  = [65, 97, 66, 63]; // 'A', 'a', 'B', '?'
    let p1s: const i64[2] = [0, 5];
    for a in 0..2 {
        for b in 0..4 {
            for p in 0..2 {
                let inits: const u8[2]  = [c0s[a], c1s[b]];
                let pgs:   const i64[2] = [1, p1s[p]];
                let exp = c0s[a] == 65 && c1s[b] != 63 && p1s[p] > 0;
                let r = publish_index::group_index(inits[..], pgs[..], 2);
                let wg = if c1s[b] == 66 { 2 } else { 1 };
                let post = if exp { r.rc == 0 && r.group_count == wg } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
