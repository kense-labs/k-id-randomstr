namespace id_randomstr_core;
import std;

inline fn next_u64(state: u64&) -> u64 {
    state += 0x9e3779b97f4a7c15;
    var z = state;
    z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9;
    z = (z ^ (z >> 27)) * 0x94d049bb133111eb;
    return z ^ (z >> 31);
}

inline fn all_in_alphabet(s: const u8[:], alpha: const u8[:]) -> bool {
    var b0: u64 = 0;
    var b1: u64 = 0;
    var b2: u64 = 0;
    var b3: u64 = 0;
    for i in 0..alpha.len {
        let c = alpha[i] as u64;
        let bit: u64 = (1 as u64) << (c & 63);
        let w = c >> 6;
        if w == 0 { b0 |= bit; }
        else if w == 1 { b1 |= bit; }
        else if w == 2 { b2 |= bit; }
        else { b3 |= bit; }
    }
    for i in 0..s.len {
        let c = s[i] as u64;
        let bit: u64 = (1 as u64) << (c & 63);
        let w = c >> 6;
        let hit = if w == 0 { (b0 & bit) != 0 }
                  else if w == 1 { (b1 & bit) != 0 }
                  else if w == 2 { (b2 & bit) != 0 }
                  else { (b3 & bit) != 0 };
        if !hit { return false; }
    }
    return true;
}
