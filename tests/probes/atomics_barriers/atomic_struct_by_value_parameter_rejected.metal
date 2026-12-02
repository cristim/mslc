// EXPECT: error holds an atomic and cannot be copied
// Apple: call to implicitly-deleted copy constructor of the struct.
#include <metal_stdlib>
using namespace metal;
struct C { atomic_uint n; uint x; };
uint f(C c) { return c.x; }
kernel void k(device uint* o [[buffer(0)]], device C* c [[buffer(1)]]) { o[0] = f(*c); }
