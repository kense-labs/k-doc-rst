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
    print("E2E OK");
}
