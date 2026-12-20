import std;
import verify_freeze from "..";

fn main() {
    let f1 = verify_freeze::freeze_rules("inv: x >= 0", 0);
    assert(f1.ok && f1.digest > 0);
    let f2 = verify_freeze::freeze_rules("inv: x >= 0", f1.digest);
    assert(f2.ok && f2.digest == f1.digest);

    let drift = verify_freeze::freeze_rules("inv: x > 0", f1.digest);
    assert(!drift.ok && drift.rc == 2);
    assert(verify_freeze::freeze_diagnostic(drift.rc) == "frozen_rule_digest_mismatch");
    print("E2E OK");
}
