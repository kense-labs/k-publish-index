namespace publish_index;

import std;
import .internal.publish_index_core;

struct IndexGroups {
    ok:          bool = false,
    rc:          i64  = 0,
    group_count: i64  = 0,
    entry_count: i64  = 0,
}

inline fn index_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_index_terms"; }
    return "invalid_term_initial_or_page";
}

inline fn group_index(initials: const u8[:], pages: const i64[:], n: i64) -> IndexGroups {
    if n <= 0 || n > 16 || n > initials.len || n > pages.len {
        return IndexGroups { ok: false, rc: 1, .. };
    }
    var seen:   bool[26] = [false; 26];
    var groups: i64      = 0;
    for i in 0..n {
        let bucket = publish_index_core::letter_bucket(initials[i]);
        if bucket < 0 || bucket >= 26 || pages[i] <= 0 {
            return IndexGroups { ok: false, rc: 2, .. };
        }
        if !seen[bucket] { seen[bucket] = true; groups += 1; }
    }
    return IndexGroups { ok: true, rc: 0, group_count: groups, entry_count: n };
}
