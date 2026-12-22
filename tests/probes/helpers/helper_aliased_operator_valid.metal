// operator+= is a member function: 2 and 10.
// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpLoad %[A-Za-z0-9_]+ (%[0-9]+)[^=%]+%[0-9]+ = OpFunctionCall %_struct_[0-9]+
// DISASM-MATCH-CAPTURED: OpFunctionCall %_struct_[0-9]+ %[0-9]+ $2 $1[^ 0-9]
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m;
    thread C &operator+=(const thread C &o) { n += o.n; m += o.m; return *this; } };
kernel void k(device uint *o [[buffer(0)]]) {
    C a = { 1u, 5u };
    a += a;
    o[0] = a.n;
    o[1] = a.m;
}
