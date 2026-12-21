namespace publish_index_core;

import std;

inline fn letter_bucket(c: u8) -> i64 {
    if c >= 65 && c <= 90 { return (c as i64) - 65; }
    if c >= 97 && c <= 122 { return (c as i64) - 97; }
    return -1;
}
