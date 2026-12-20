import std;
import ffi_objc from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let cls = ffi_objc::ObjcClass { .. };
    let sels = [0, 10, 20, 30];
    for recv in 0..3 {
        for si in 0..4 {
            let sel = sels[si];
            let exp = sel > 0 && (recv == 0 || sel == 10 || sel == 20);
            let want_v = if recv == 0 { 0 } else if sel == 10 { 101 } else { 202 };
            let r = ffi_objc::send_message(cls, recv, sel);
            let post = if exp {
                r.rc == 0 && r.ret_val == want_v && r.was_nil == (recv == 0)
            } else {
                r.rc > 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
