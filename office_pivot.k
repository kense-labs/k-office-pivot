namespace office_pivot;

import std;
import .internal.office_pivot_core;

struct PivotCell {
    ok:    bool = false,
    rc:    i64  = 0,
    value: i64  = 0,
    count: i64  = 0,
}

fn pivot_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_pivot_agg_or_target"; }
    if rc == 2 { return "empty_pivot_group"; }
    return "unknown_error";
}

fn group_cells(keys: i64[4]&, vals: i64[4]&, target_key: i64, agg_mode: i64) -> PivotCell {
    if !office_pivot_core::valid_agg(agg_mode) || target_key < 0 {
        return PivotCell { ok: false, rc: 1, .. };
    }
    var sum: i64 = 0;
    var cnt: i64 = 0;
    for i in 0..4 {
        if keys[i] == target_key {
            sum += vals[i];
            cnt += 1;
        }
    }
    if cnt == 0 {
        return PivotCell { ok: false, rc: 2, .. };
    }
    if agg_mode == 0 { return PivotCell { ok: true, rc: 0, value: sum, count: cnt }; }
    if agg_mode == 1 { return PivotCell { ok: true, rc: 0, value: cnt, count: cnt }; }
    if agg_mode == 2 { return PivotCell { ok: true, rc: 0, value: sum / cnt, count: cnt }; }
    return PivotCell { ok: false, rc: 1, .. };
}
