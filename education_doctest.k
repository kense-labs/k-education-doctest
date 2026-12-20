namespace education_doctest;

import std;
import .internal.education_doctest_core;

struct DoctestResult {
    ok:     bool = false,
    rc:     i64  = 0,
    passed: bool = false,
}

fn doctest_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "snippet_failed_to_compile"; }
    return "snippet_outcome_mismatch";
}

fn test_snippet(compiled: bool, exit_code: i64, expect_err: bool) -> DoctestResult {
    if !compiled {
        return DoctestResult { ok: false, rc: 1, passed: false };
    }
    if !education_doctest_core::verdict_match(exit_code, expect_err) {
        return DoctestResult { ok: false, rc: 2, passed: false };
    }
    return DoctestResult { ok: true, rc: 0, passed: true };
}
