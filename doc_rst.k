namespace doc_rst;

import std;
import .internal.doc_rst_core;

struct Section {
    title: u8[..63] = "",
    level: i64      = 0,
}

struct RstDoc {
    sections: Section[16] = [Section { .. }; 16],
    count:    i64         = 0,
}

inline fn rst_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 {
        return "ok";
    }
    if rc == 1 {
        return "underline_too_short";
    }
    if rc == 2 {
        return "mixed_underline_chars";
    }
    return "orphan_underline";
}

fn parse_sections(src: const u8[:], out: RstDoc&) -> i64 {
    var next = RstDoc { .. };
    var prev: u8[..63] = "";
    var has_prev = false;
    for raw in split(src, '\n') {
        var line = raw;
        if line.len > 0 && line[line.len - 1] == 13 {
            line = line[..line.len - 1];
        }
        let lvl = doc_rst_core::is_adorn_line(line);
        if lvl < 0 {
            return 2;
        }
        if lvl > 0 {
            if !has_prev {
                return 3;
            }
            let ul = line;
            if ul.len < prev.len {
                return 1;
            }
            if next.count < 16 {
                next.sections[(next.count) & 15] = Section { title: prev[..], level: lvl };
                next.count += 1;
            }
            has_prev = false;
            prev = "";
        } else if line.len > 0 && line.len <= 63 {
            prev = line;
            has_prev = true;
        } else {
            has_prev = false;
            prev = "";
        }
    }
    for i in next.count {
        out.sections[i & 15] = next.sections[i & 15];
    }
    out.count = next.count;
    return 0;
}

inline fn find_section(doc: RstDoc&, title: const u8[:]) -> i64 {
    for i in doc.count {
        if doc.sections[i & 15].title[..] == title {
            return i;
        }
    }
    return -1;
}

inline fn count_by_level(doc: RstDoc&, level: i64) -> i64 {
    var n: i64 = 0;
    for i in doc.count {
        if doc.sections[i & 15].level == level {
            n += 1;
        }
    }
    return n;
}

inline fn max_level(doc: RstDoc&) -> i64 {
    var m: i64 = 0;
    for i in doc.count {
        let lvl = doc.sections[i & 15].level;
        if lvl > m { m = lvl; }
    }
    return m;
}

inline fn is_valid_rst(src: const u8[:]) -> bool {
    var doc = RstDoc { .. };
    return parse_sections(src, doc) == 0;
}

fn format_section(title: const u8[:], level: i64, out: u8[>..]&) {
    out.clear();
    out.append(title);
    out.push(10);
    let ch: u8 = if level == 1 { 61 } else if level == 2 { 45 } else { 126 };
    for _ in title.len {
        out.push(ch);
    }
    out.push(10);
}
