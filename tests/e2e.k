import std;
import office_pivot from "..";

fn main() {
    var k: i64[4] = [1, 2, 1, 1];
    var v: i64[4] = [10, 50, 20, 30];
    let avg = office_pivot::group_cells(k, v, 1, 2);
    assert(avg.ok && avg.count == 3 && avg.value == 20);

    let miss = office_pivot::group_cells(k, v, 9, 0);
    assert(!miss.ok && miss.rc == 2);
    assert(office_pivot::pivot_diagnostic(miss.rc) == "empty_pivot_group");

    let sum = office_pivot::group_cells(k, v, 1, 0);
    assert(sum.ok && sum.value == 60);
    assert(office_pivot::pivot_diagnostic(0) == "ok");
    assert(office_pivot::pivot_diagnostic(1) == "invalid_pivot_agg_or_target");
    assert(office_pivot::pivot_diagnostic(2) == "empty_pivot_group");
    assert(office_pivot::pivot_diagnostic(99) == "unknown_error");
    let cov_bad = office_pivot::group_cells(k, v, 1, 9);
    assert(!cov_bad.ok && cov_bad.rc == 1);
    let cov_cnt = office_pivot::group_cells(k, v, 1, 1);
    assert(cov_cnt.ok && cov_cnt.value == 3 && cov_cnt.count == 3);
    print("E2E OK");
}
