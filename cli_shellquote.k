namespace cli_shellquote;

import std;
import .internal.cli_shellquote_core;

struct QuoteResult {
    ok:     bool      = false,
    rc:     i64       = 0,
    quoted: bool      = false,
    text:   u8[..127] = "",
}

inline fn shellquote_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "nul_byte_not_representable"; }
    if rc == 2 { return "quoted_arg_overflow"; }
    return "unknown_error";
}

inline fn quote_arg(arg: const u8[:]) -> QuoteResult {
    if cli_shellquote_core::has_nul(arg) {
        return QuoteResult { ok: false, rc: 1, .. };
    }
    if arg.len == 0 {
        return QuoteResult { ok: true, rc: 0, quoted: true, text: "''" };
    }
    if cli_shellquote_core::is_safe_bare(arg) {
        if arg.len > 127 { return QuoteResult { ok: false, rc: 2, .. }; }
        var r = QuoteResult { ok: true, rc: 0, quoted: false, .. };
        r.text = arg;
        return r;
    }
    var out: u8[>..] = [];
    out.push(39);
    for i in 0..arg.len {
        if arg[i] == 39 {
            out.append("'\\''");
        } else {
            out.push(arg[i]);
        }
    }
    out.push(39);
    if out.len > 127 {
        return QuoteResult { ok: false, rc: 2, .. };
    }
    var r = QuoteResult { ok: true, rc: 0, quoted: true, .. };
    r.text = out[..];
    return r;
}
