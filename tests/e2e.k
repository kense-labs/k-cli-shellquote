import std;
import cli_shellquote from "..";

fn main() {
    let r1 = cli_shellquote::quote_arg("/usr/bin/k");
    assert(r1.ok && !r1.quoted && r1.text[..] == "/usr/bin/k");

    let r2 = cli_shellquote::quote_arg("a b");
    assert(r2.ok && r2.quoted && r2.text[..] == "'a b'");

    let r3 = cli_shellquote::quote_arg("a'b");
    assert(r3.ok && r3.quoted && r3.text[..] == "'a'\\''b'");

    var nul_arg: u8[>..] = [];
    nul_arg.push(97); nul_arg.push(0);
    let e = cli_shellquote::quote_arg(nul_arg[..]);
    assert(!e.ok && e.rc == 1);
    assert(cli_shellquote::shellquote_diagnostic(e.rc) == "nul_byte_not_representable");
    assert(cli_shellquote::shellquote_diagnostic(2) == "quoted_arg_overflow");
    assert(cli_shellquote::shellquote_diagnostic(99) == "unknown_error");
    let r0 = cli_shellquote::quote_arg("");
    assert(r0.ok && r0.quoted && r0.text[..] == "''");
    var big: u8[>..] = [];
    big.push(32);
    for _ in 0..130 { big.push(97); }
    let e2 = cli_shellquote::quote_arg(big[..]);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
