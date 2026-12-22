// The write and the read are in a function the helper passes both on to.
// EXPECT: error the call to "two" passes one object as "a" and as "b"
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
uint wr(const thread C &a, thread C &b) { b.n += 1u; return a.n; }
uint two(const thread C &a, thread C &b) { return wr(a, b); }
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    o[0] = two(c, c);
}
