import std;
import cli_shellquote from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for kind in 0..8 {
        for rep in 0..2 {
            var buf: u8[>..] = [];
            var exp = true;
            var want_q = false;
            if kind == 0 { want_q = true; }
            else if kind == 1 { buf.append("plain_1"); }
            else if kind == 2 { buf.append("a b"); want_q = true; }
            else if kind == 3 { buf.append("$HOME"); want_q = true; }
            else if kind == 4 { buf.append("it's"); want_q = true; }
            else if kind == 5 { buf.append("a;rm"); want_q = true; }
            else if kind == 6 { buf.append("ok"); buf.push(0); exp = false; }
            else { buf.push(0); exp = false; }
            if rep == 1 && exp && kind > 0 { buf.append("z"); }
            let r = cli_shellquote::quote_arg(buf[..]);
            let post = if exp {
                r.rc == 0 && r.quoted == want_q && (if want_q { r.text.len >= 2 && r.text[0] == 39 && r.text[r.text.len - 1] == 39 } else { r.text[..] == buf[..] })
            } else {
                r.rc == 1 && r.text.len == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
