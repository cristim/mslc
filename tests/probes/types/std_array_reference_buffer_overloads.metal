// EXPECT: valid
// The address space of the array chooses between reference overloads.
#include <metal_stdlib>
using namespace metal;
struct S { array<uint, 4> v; };
static uint f(device array<uint, 4> &r) { return r[0]; }
static uint f(constant array<uint, 4> &r) { return r[1]; }
kernel void k(device S *s [[buffer(0)]], constant S &c [[buffer(1)]], device uint *o [[buffer(2)]]) {
    o[0] = f(s->v) + f(c.v);
}
