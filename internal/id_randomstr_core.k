namespace id_randomstr_core;
import std;

fn next_u64(state: u64&) -> u64 {
    state += 0x9e3779b97f4a7c15;
    var z = state;
    z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9;
    z = (z ^ (z >> 27)) * 0x94d049bb133111eb;
    return z ^ (z >> 31);
}

fn all_in_alphabet(s: const u8[:], alpha: const u8[:]) -> bool {
    for i in s.len {
        if !contains(alpha, s[i]) { return false; }
    }
    return true;
}
