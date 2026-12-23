// A literal, a member and a returned value are each passed in a variable of the call: 3, 8 and 9.
// EXPECT: valid
// DISASM-NO-MATCH: OpFunctionParameter %_struct_[0-9]+
// DISASM-MATCH: OpFunctionParameter %_ptr_Function_uint[^=%]+%[0-9]+ = OpFunctionParameter %_ptr_Function_uint
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m;
    uint rd(thread C &b) const { b.n += 1u; return n; } };
C make() { C r = { 9u, 9u }; return r; }
uint add(const thread uint &a, thread uint &b) { b += 1u; return a + b; }
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    uint x = 1u;
    o[0] = add(1u, x);
    o[1] = add(c.m, x);
    o[2] = make().rd(c);
}
