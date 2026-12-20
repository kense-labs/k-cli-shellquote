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
    print("E2E OK");
}
