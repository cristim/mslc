// A uint and a C cannot be one variable, so writing s leaves what a refers to: 13.
// EXPECT: valid
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
const thread C &idc(const thread C &a) { return a; }
uint gr(const thread C &c, uint x) { return c.n * 10u + x; }
uint f(const thread C &a, thread C &b, thread uint &s) { b.m += 1u; return gr(idc(a), s++); }
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    C d = { 2u, 7u };
    uint s = 3u;
    o[0] = f(c, d, s);
}
