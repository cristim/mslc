// EXPECT: error holds the atomic_bool member "inner.b", cannot be constructed or assigned
// MSL 2.6: atomics are not copyable, so a struct with an atomic_bool member is not constructed or assigned.
#include <metal_stdlib>
using namespace metal;
struct I { atomic_bool b[2]; };
struct S { uint n; I inner; };
kernel void k(device S* p [[buffer(0)]]) { p[1] = p[0]; }
