// No other parameter can write a C, so the reference stays a copy: 1.
// EXPECT: valid
// DISASM-MATCH: OpFunctionParameter %_struct_[0-9]+[^=%]+%[0-9]+ = OpFunctionParameter %_ptr_Function_uint
// DISASM-NO-MATCH: OpFunctionParameter %_ptr_Function__struct_[0-9]+
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
uint nx(const thread C &a, thread uint &s) { s += 1u; return a.n; }
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    uint s = 0u;
    o[0] = nx(c, s);
}
