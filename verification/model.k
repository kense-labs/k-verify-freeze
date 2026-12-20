import std;
import verify_freeze from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let d1 = verify_freeze::freeze_rules("r1", 0).digest;
    let d2 = verify_freeze::freeze_rules("r2", 0).digest;
    var idx: i64 = 0;
    for ri in 0..4 {
        for di in 0..4 {
            let rule = if ri == 0 { "" } else if ri == 1 { "r1" } else if ri == 2 { "r2" } else { "r3" };
            let exp_d = if di == 0 { -1 } else if di == 1 { 0 } else if di == 2 { d1 } else { d2 };
            let valid_in = ri != 0 && di != 0;
            let match_d = di == 1 || (ri == 1 && di == 2) || (ri == 2 && di == 3);
            let exp = valid_in && match_d;
            let r = verify_freeze::freeze_rules(rule, exp_d);
            let post = if exp { r.rc == 0 && r.digest > 0 } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
