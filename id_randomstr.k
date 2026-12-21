namespace id_randomstr;
import std;
import .internal.id_randomstr_core;

struct GenMeta {
    length: i64 = 0,
}

inline fn randomstr_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "alphabet must be non-empty and <= 128 bytes"; }
    return "length must be in 1..128";
}

inline fn generate_text(alphabet: const u8[:], length: i64, seed: u64, out: u8[>..]&) -> i64 {
    if alphabet.len == 0 || alphabet.len > 128 {
        return 1;
    }
    if length < 1 || length > 128 {
        return 2;
    }
    var st = seed;
    let alen = alphabet.len as u64;
    for i in length {
        let idx = (id_randomstr_core::next_u64(st) % alen) as i64;
        out.push(id_randomstr_core::_k_at(alphabet[..], idx));
    }
    return 0;
}

inline fn valid_output(s: const u8[:], alphabet: const u8[:]) -> bool {
    return id_randomstr_core::all_in_alphabet(s, alphabet);
}
