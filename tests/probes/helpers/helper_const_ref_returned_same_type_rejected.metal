// a and b may be one object, which C++ would read after b.n is written (cristim/mslc#574).
// EXPECT: error may write the object that a returned reference refers to
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
const thread C &idc(const thread C &a) { return a; }
uint gr(const thread C &c, uint x) { return c.n * 10u + x; }
uint f(const thread C &a, thread C &b) { return gr(idc(a), b.n++); }
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    o[0] = f(c, c);
}
