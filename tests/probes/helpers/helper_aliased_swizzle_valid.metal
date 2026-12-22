// The right side is read whole before the components are written: 2 and 1.
// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpLoad %[A-Za-z0-9_]+ (%[0-9]+)[^=%]+%[0-9]+ = OpFunctionCall %void
// DISASM-MATCH-CAPTURED: OpFunctionCall %void %[0-9]+ $2 $1[^ 0-9]
#include <metal_stdlib>
using namespace metal;
struct C { float2 v;
    void add(const thread C &o) { v.xy = o.v.yx; } };
kernel void k(device uint *o [[buffer(0)]]) {
    C a = { float2(1.0f, 2.0f) };
    a.add(a);
    o[0] = uint(a.v.x);
    o[1] = uint(a.v.y);
}
