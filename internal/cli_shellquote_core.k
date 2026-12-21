namespace cli_shellquote_core;

import std;

inline fn is_safe_byte(b: u8) -> bool {
    return (b >= 97 && b <= 122) || (b >= 65 && b <= 90) || (b >= 48 && b <= 57) || b == 45 || b == 95 || b == 46 || b == 47 || b == 58;
}

inline fn is_safe_bare(s: const u8[:]) -> bool {
    if s.len == 0 { return false; }
    for i in 0..s.len {
        if !is_safe_byte(s[i]) { return false; }
    }
    return true;
}

inline fn has_nul(s: const u8[:]) -> bool {
    for i in 0..s.len {
        if s[i] == 0 { return true; }
    }
    return false;
}
