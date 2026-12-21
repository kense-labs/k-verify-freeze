namespace verify_freeze;

import std;
import .internal.verify_freeze_core;

struct FreezeResult {
    ok:     bool = false,
    rc:     i64  = 0,
    digest: i64  = 0,
}

inline fn freeze_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_rule_payload"; }
    if rc == 2 { return "frozen_rule_digest_mismatch"; }
    return "unknown_error";
}

inline fn freeze_rules(rules: const u8[:], expected_digest: i64) -> FreezeResult {
    if rules.len == 0 || expected_digest < 0 {
        return FreezeResult { ok: false, rc: 1, digest: 0 };
    }
    let digest = verify_freeze_core::fnv1a_32(rules);
    if expected_digest != 0 && digest != expected_digest {
        return FreezeResult { ok: false, rc: 2, digest: digest };
    }
    return FreezeResult { ok: true, rc: 0, digest: digest };
}
