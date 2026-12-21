import std;
import id_randomstr from "..";

fn main() {
    let alpha: const u8[:] = "ABCDEF0123456789";
    var s1: u8[>..] = [];
    var s2: u8[>..] = [];
    // 01: deterministic constrained-alphabet generation
    assert(id_randomstr::generate_text(alpha, 16, 2026, s1) == 0 && s1.len == 16);
    assert(id_randomstr::generate_text(alpha, 16, 2026, s2) == 0 && s1[..] == s2[..]);
    assert(id_randomstr::valid_output(s1[..], alpha));

    // 02: length=0 & empty alphabet diagnostics
    var bad: u8[>..] = [];
    let rc_len = id_randomstr::generate_text(alpha, 0, 1, bad);
    assert(rc_len == 2 && bad.len == 0 && id_randomstr::randomstr_diagnostic(rc_len) == "length must be in 1..128");
    let rc_a = id_randomstr::generate_text("", 8, 1, bad);
    assert(rc_a == 1 && id_randomstr::randomstr_diagnostic(rc_a) == "alphabet must be non-empty and <= 128 bytes");

    // 03: single-char alphabet produces constant repeated char
    var ones: u8[>..] = [];
    assert(id_randomstr::generate_text("K", 5, 99, ones) == 0 && ones[..] == "KKKKK");

    // 04: presets, generate_into, has_unique_chars
    var hx: u8[>..] = [];
    assert(id_randomstr::generate_hex(8, 42, hx) == 0 && hx.len == 8 && id_randomstr::valid_output(hx[..], "0123456789abcdef"));
    var dg: u8[>..] = [];
    assert(id_randomstr::generate_digits(6, 42, dg) == 0 && dg.len == 6 && id_randomstr::valid_output(dg[..], "0123456789"));
    var an: u8[>..] = [];
    assert(id_randomstr::generate_alnum(10, 42, an) == 0 && an.len == 10);
    var fixed: u8[128] = [0; 128];
    assert(id_randomstr::generate_into(alpha, 16, 2026, fixed) == 0 && fixed[0..16] == s1[..]);
    assert(id_randomstr::has_unique_chars("abcdef") && !id_randomstr::has_unique_chars("abca"));
    print("E2E OK");
}
