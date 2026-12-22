// The same, with the object named through a local reference: 21.
// EXPECT: error may write the object that a returned reference refers to
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
uint g(const thread uint &a, uint x) { return a * 10u + x; }
thread uint &id(thread uint &a) { return a; }
uint f(thread uint &c, thread C &t) { return g(id(c), t.n++); }
uint h(thread C &p, thread C &q) { thread C &r = p; return f(r.n, q); }
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    o[0] = h(c, c);
}
