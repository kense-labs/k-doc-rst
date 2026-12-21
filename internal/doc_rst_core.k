namespace doc_rst_core;

import std;

inline fn adorn_level(b: u8) -> i64 {
    if b == 61 {
        return 1;
    }
    if b == 45 {
        return 2;
    }
    if b == 126 {
        return 3;
    }
    return 0;
}

inline fn is_adorn_line(s: const u8[:]) -> i64 {
    if s.len == 0 {
        return 0;
    }
    let lvl = adorn_level(s[0]);
    if lvl == 0 {
        return 0;
    }
    for i in 1..s.len {
        if s[i] != s[0] {
            return -1;
        }
    }
    return lvl;
}
