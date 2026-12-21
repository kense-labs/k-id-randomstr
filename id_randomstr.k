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
    if (alen & (alen - 1)) == 0 {
        let mask = alen - 1;
        for _ in 0..length {
            let idx = (id_randomstr_core::next_u64(st) & mask) as i64;
            out.push(alphabet[idx]);
        }
    } else {
        for _ in 0..length {
            let idx = (id_randomstr_core::next_u64(st) % alen) as i64;
            out.push(alphabet[idx]);
        }
    }
    return 0;
}

inline fn generate_into(alphabet: const u8[:], length: i64, seed: u64, out: u8[128]&) -> i64 {
    if alphabet.len == 0 || alphabet.len > 128 { return 1; }
    if length < 1 || length > 128 { return 2; }
    var st = seed;
    let alen = alphabet.len as u64;
    if (alen & (alen - 1)) == 0 {
        let mask = alen - 1;
        for i in 0..length {
            out[i] = alphabet[(id_randomstr_core::next_u64(st) & mask) as i64];
        }
    } else {
        for i in 0..length {
            out[i] = alphabet[(id_randomstr_core::next_u64(st) % alen) as i64];
        }
    }
    return 0;
}

inline fn generate_hex(length: i64, seed: u64, out: u8[>..]&) -> i64 {
    return generate_text("0123456789abcdef", length, seed, out);
}

inline fn generate_digits(length: i64, seed: u64, out: u8[>..]&) -> i64 {
    return generate_text("0123456789", length, seed, out);
}

inline fn generate_alnum(length: i64, seed: u64, out: u8[>..]&) -> i64 {
    return generate_text("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz", length, seed, out);
}

inline fn valid_output(s: const u8[:], alphabet: const u8[:]) -> bool {
    return id_randomstr_core::all_in_alphabet(s, alphabet);
}

inline fn has_unique_chars(alphabet: const u8[:]) -> bool {
    var b0: u64 = 0;
    var b1: u64 = 0;
    var b2: u64 = 0;
    var b3: u64 = 0;
    for i in 0..alphabet.len {
        let c = alphabet[i] as u64;
        let bit: u64 = (1 as u64) << (c & 63);
        let w = c >> 6;
        if w == 0 {
            if (b0 & bit) != 0 { return false; }
            b0 |= bit;
        } else if w == 1 {
            if (b1 & bit) != 0 { return false; }
            b1 |= bit;
        } else if w == 2 {
            if (b2 & bit) != 0 { return false; }
            b2 |= bit;
        } else {
            if (b3 & bit) != 0 { return false; }
            b3 |= bit;
        }
    }
    return true;
}
