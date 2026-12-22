// A pointer to array elements is not loaded as an array after the arguments.
// EXPECT: error "p" is an array, which is not a value
#include <metal_stdlib>
using namespace metal;
struct C { uint v; uint bump(uint x) { v += x; return v; } uint get(uint x) const { return v * 10u + x; } };
uint viap(thread C *p) { return p->get(p->bump(1u)); }
kernel void k(device uint *o [[buffer(0)]]) {
    C a[2] = { { 1u }, { 5u } };
    o[0] = viap(a);
}
