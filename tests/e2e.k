import std;
import doc_rst from "..";

fn main() {
    var doc = doc_rst::RstDoc { .. };
    let rc = doc_rst::parse_sections("Intro\n=====\n\nDetails\n-------\n", doc);
    assert(rc == 0 && doc.count == 2);
    assert(doc.sections[0].title[..] == "Intro" && doc.sections[0].level == 1);
    assert(doc.sections[1].title[..] == "Details" && doc.sections[1].level == 2);

    let rc_s = doc_rst::parse_sections("LongTitle\n===\n", doc);
    assert(rc_s == 1 && doc_rst::rst_diagnostic(rc_s) == "underline_too_short");
    assert(doc.count == 2);

    // CRLF, tilde level-3, mixed underline, orphan underline & diagnostics
    var d2 = doc_rst::RstDoc { .. };
    assert(doc_rst::parse_sections("Sub\r\n~~~\r\n", d2) == 0 && d2.count == 1 && d2.sections[0].level == 3);
    assert(doc_rst::parse_sections("Title\n=-=\n", d2) == 2);
    assert(doc_rst::parse_sections("===\n", d2) == 3);
    assert(doc_rst::rst_diagnostic(0) == "ok");
    assert(doc_rst::rst_diagnostic(2) == "mixed_underline_chars");
    assert(doc_rst::rst_diagnostic(3) == "orphan_underline");
    assert(doc_rst::find_section(doc, "Details") == 1);
    assert(doc_rst::find_section(doc, "Missing") == -1);
    assert(doc_rst::count_by_level(doc, 1) == 1 && doc_rst::count_by_level(doc, 2) == 1);
    assert(doc_rst::max_level(doc) == 2);
    assert(doc_rst::is_valid_rst("Intro\n=====\n") && !doc_rst::is_valid_rst("Long\n==\n"));
    var fmt = str("");
    doc_rst::format_section("Intro", 1, fmt);
    assert(fmt == "Intro\n=====\n");
    print("E2E OK");
}
