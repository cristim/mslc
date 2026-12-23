// Two mutable references name one object and are passed on, three helpers deep: 2.
// EXPECT: valid
// DISASM-NO-MATCH: OpFunctionParameter %_struct_[0-9]+
// DISASM-CAPTURE: (%[0-9]+) = OpVariable %_ptr_Function__struct_[0-9]+ Function
// DISASM-MATCH-CAPTURED: OpFunctionCall %uint %[0-9]+ $1 $1
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
uint wr(const thread C &a, thread C &b) { b.n += 1u; return a.n; }
uint f2(thread C &a, thread C &b) { return wr(a, b); }
uint f3(thread C &a, thread C &b) { return f2(a, b); }
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    o[0] = f3(c, c);
}
