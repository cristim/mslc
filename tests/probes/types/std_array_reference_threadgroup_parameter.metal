// EXPECT: valid
// A "threadgroup array<T, N>&" parameter is the caller's array.
// DISASM-CAPTURE: (%[0-9]+) = OpAccessChain %_ptr_Workgroup_uint %[0-9]+ %int_1[^_0-9]
// DISASM-CAPTURE: (%[0-9]+) = OpBitcast %uint %int_2[^_0-9]
// DISASM-MATCH-CAPTURED: OpStore $1 $2[^0-9]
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
