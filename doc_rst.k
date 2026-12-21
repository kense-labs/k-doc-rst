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

fn rst_diagnostic(rc: i64) -> const u8[:] {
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
    out = next;
    return 0;
}
