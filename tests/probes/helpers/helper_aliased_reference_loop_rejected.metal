// The read comes before the write in the body, and after it in the next round.
// EXPECT: error passes one object as "a" and as "b"
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
uint lp(const thread C &a, thread C &b) {
    uint s = 0u;
    for (uint i = 0u; i < 3u; ++i) { s += a.n; b.n += 1u; }
    return s;
}
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    o[0] = lp(c, c);
}
