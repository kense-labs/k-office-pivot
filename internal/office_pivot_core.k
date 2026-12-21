namespace office_pivot_core;

inline fn valid_agg(m: i64) -> bool { return m >= 0 && m <= 2; } // 0=SUM, 1=COUNT, 2=AVG
