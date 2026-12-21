import std;
import doc_rst from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ul_len in 2..7 {
        for char_kind in 3 {
            for mixed in 2 {
                var s = str("Hello\n");
                let ch: u8 = if char_kind == 0 { 61 } else if char_kind == 1 { 45 } else { 126 };
                for j in ul_len {
                    if mixed == 1 && j == ul_len - 1 {
                        s.push(43);
                    } else {
                        s.push(ch);
                    }
                }
                let expected = mixed == 0 && ul_len >= 5;
                var doc = doc_rst::RstDoc { .. };
                let rc = doc_rst::parse_sections(s[..], doc);
                let actual = rc == 0;
                let post = if expected {
                    doc.count == 1 && doc.sections[0].level == char_kind + 1
                } else {
                    doc.count == 0 && rc != 0
                };
                law(idx, expected, actual, post);
                idx += 1;
            }
        }
    }
    let sample = "Intro\n=====\n\nSub\n---\n";
    var d_api = doc_rst::RstDoc { .. };
    let rc_api = doc_rst::parse_sections(sample, d_api);
    var fmt = str("");
    doc_rst::format_section("Intro", 1, fmt);
    let post_api = rc_api == 0
        && doc_rst::find_section(d_api, "Sub") == 1
        && doc_rst::count_by_level(d_api, 1) == 1
        && doc_rst::max_level(d_api) == 2
        && doc_rst::is_valid_rst(sample)
        && fmt == "Intro\n=====\n";
    law(idx, true, rc_api == 0, post_api);
}
