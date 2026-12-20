namespace education_doctest_core;

import std;

fn verdict_match(exit_code: i64, expect_err: bool) -> bool {
    if expect_err { return exit_code != 0; }
    return exit_code == 0;
}
