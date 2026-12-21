namespace ffi_objc;

import std;
import .internal.ffi_objc_core;

struct ObjcClass {
    count: i64    = 2,
    sels:  i64[8] = [10, 20, 0, 0, 0, 0, 0, 0],
    imps:  i64[8] = [101, 202, 0, 0, 0, 0, 0, 0],
}

struct MsgResult {
    ok:      bool = false,
    rc:      i64  = 0,
    ret_val: i64  = 0,
    was_nil: bool = false,
}

inline fn objc_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid selector id"; }
    return "unrecognized selector sent to instance";
}

inline fn send_message(cls: const ObjcClass&, receiver_id: i64, selector: i64) -> MsgResult {
    if selector <= 0 {
        return MsgResult { ok: false, rc: 1, .. };
    }
    if receiver_id == 0 {
        return MsgResult { ok: true, rc: 0, ret_val: 0, was_nil: true };
    }
    let imp = ffi_objc_core::lookup_imp(cls.sels[..], cls.imps[..], cls.count, selector);
    if imp < 0 {
        return MsgResult { ok: false, rc: 2, .. };
    }
    return MsgResult { ok: true, rc: 0, ret_val: imp, was_nil: false };
}
