import std;
import publish_index from "..";

fn main() {
    let init: const u8[:]  = "AaB";
    let pgs:  const i64[3] = [10, 20, 30];
    let r = publish_index::group_index(init, pgs[..], 3);
    assert(r.ok && r.group_count == 2 && r.entry_count == 3);

    let bad_init: const u8[:] = "A1";
    let bad = publish_index::group_index(bad_init, pgs[..], 2);
    assert(!bad.ok && bad.rc == 2);
    assert(publish_index::index_diagnostic(bad.rc) == "invalid_term_initial_or_page");

    let e1 = publish_index::group_index(init, pgs[..], 0);
    assert(!e1.ok && e1.rc == 1);
    assert(publish_index::index_diagnostic(0) == "ok");
    assert(publish_index::index_diagnostic(1) == "empty_index_terms");
    print("E2E OK");
}
