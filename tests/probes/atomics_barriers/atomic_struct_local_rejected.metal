// EXPECT: error holds an atomic and cannot be copied
// Apple: call to implicitly-deleted default constructor (or copy constructor) of the struct.
#include <metal_stdlib>
using namespace metal;
struct C { atomic_uint n; uint x; };
kernel void k(device uint* o [[buffer(0)]], device C* c [[buffer(1)]]) { C l = *c; o[0] = l.x; }
