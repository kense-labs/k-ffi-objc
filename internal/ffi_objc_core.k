namespace ffi_objc_core;

import std;

inline fn lookup_imp(sels: const i64[:], imps: const i64[:], count: i64, sel: i64) -> i64 {
    for i in 0..count {
        if sels[(i) & 7] == sel { return imps[(i) & 7]; }
    }
    return -1;
}
