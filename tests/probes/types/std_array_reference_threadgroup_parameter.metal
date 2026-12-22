// EXPECT: valid
// A "threadgroup array<T, N>&" parameter is the caller's array.
// DISASM-MATCH: OpStore %[0-9]+ %uint_2[^0-9]
// DISASM-NO-MATCH: OpVariable %_ptr_Function__arr_uint_uint_4
#include <metal_stdlib>
using namespace metal;
static void set(threadgroup array<uint, 4> &r) { r[1] = 2; }
static uint get(const threadgroup array<uint, 4> &r) { return r[1] + r.size(); }
kernel void k(device uint *o [[buffer(0)]]) {
    threadgroup array<uint, 4> g;
    set(g);
    o[0] = get(g);
}
