import std;
import education_doctest from "..";

fn main() {
    let p = education_doctest::test_snippet(true, 0, false);
    assert(p.ok && p.passed);
    let pe = education_doctest::test_snippet(true, 1, true);
    assert(pe.ok && pe.passed);

    let fail_c = education_doctest::test_snippet(false, 1, true);
    assert(!fail_c.ok && fail_c.rc == 1 && !fail_c.passed);
    assert(education_doctest::doctest_diagnostic(fail_c.rc) == "snippet_failed_to_compile");

    let mm = education_doctest::test_snippet(true, 1, false);
    assert(!mm.ok && mm.rc == 2 && !mm.passed);
    assert(education_doctest::doctest_diagnostic(0) == "ok");
    assert(education_doctest::doctest_diagnostic(2) == "snippet_outcome_mismatch");
    print("E2E OK");
}
