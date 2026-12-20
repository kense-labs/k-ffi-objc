import std;
import ffi_objc from "..";

fn main() {
    let cls = ffi_objc::ObjcClass { .. };
    let r1 = ffi_objc::send_message(cls, 1, 10);
    assert(r1.ok && r1.ret_val == 101 && !r1.was_nil);
    let rnil = ffi_objc::send_message(cls, 0, 99);
    assert(rnil.ok && rnil.ret_val == 0 && rnil.was_nil);

    let miss = ffi_objc::send_message(cls, 1, 99);
    assert(!miss.ok && miss.rc == 2);
    assert(ffi_objc::objc_diagnostic(miss.rc) == "unrecognized selector sent to instance");
    let e1 = ffi_objc::send_message(cls, 1, 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
