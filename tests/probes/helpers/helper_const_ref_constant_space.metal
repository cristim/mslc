// A constant reference stays as it was beside a thread reference of its type: 2.
// EXPECT: valid
// DISASM-NO-MATCH: OpFunctionParameter %_ptr_Function__struct_[0-9]+[^=%]+%[0-9]+ = OpFunctionParameter %_ptr_Function__struct_[0-9]+
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
constant C g = { 1u, 5u };
uint f(const constant C &x, thread C &b) { b.n += 1u; return x.n + b.n - 1u; }
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    o[0] = f(g, c);
}
