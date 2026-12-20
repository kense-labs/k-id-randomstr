import std;
import id_randomstr from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let lens: i64[6] = [-1, 0, 1, 4, 16, 129];
    for has_alpha in 0..2 {
        let alpha: const u8[:] = if has_alpha == 1 { "0123abcd" } else { "" };
        for li in 6 {
            let n = lens[li];
            let want = has_alpha == 1 && n >= 1 && n <= 128;
            var out: u8[>..] = [];
            let rc = id_randomstr::generate_text(alpha, n, 1234, out);
            var ok = true;
            if want {
                if rc != 0 || out.len != n || !id_randomstr::valid_output(out[..], alpha) { ok = false; }
            } else {
                if rc == 0 || out.len != 0 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
}
