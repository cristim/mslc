// Each member is read before it is written: 2 and 10.
// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpLoad %[A-Za-z0-9_]+ (%[0-9]+)[^=%]+%[0-9]+ = OpFunctionCall %void
// DISASM-MATCH-CAPTURED: OpFunctionCall %void %[0-9]+ $2 $1[^ 0-9]
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m;
    void add(const thread C &o) { n += o.n; m += o.m; } };
kernel void k(device uint *o [[buffer(0)]]) {
    C a = { 1u, 5u };
    a.add(a);
    o[0] = a.n;
    o[1] = a.m;
}
