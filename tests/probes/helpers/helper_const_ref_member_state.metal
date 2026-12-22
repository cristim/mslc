// A const member function that advances a member of its own object is given a copy of the object: 21 and 6.
// EXPECT: valid
// DISASM-MATCH: OpFunctionParameter %_struct_[0-9]+[^=%]+%[0-9]+ = OpFunctionParameter %_ptr_Function_uint
#include <metal_stdlib>
using namespace metal;
struct C { uint seed; uint m;
    uint noise() const { return m * 3u; }
    uint go(thread uint &s) const { s = s * 5u + 1u; return noise() + s; } };
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    o[0] = c.go(c.seed);
    o[1] = c.seed;
}
