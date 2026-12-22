// *this is passed on as the argument of a member function: 4.
// EXPECT: valid
// DISASM-NO-MATCH: OpFunctionParameter %_struct_[0-9]+
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m;
    void add2(const thread C &q) { n += q.n; n += q.n; }
    void go(thread C &b) { b.add2(*this); } };
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    c.go(c);
    o[0] = c.n;
}
