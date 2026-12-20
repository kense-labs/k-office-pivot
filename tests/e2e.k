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
    print("E2E OK");
}
