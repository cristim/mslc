// EXPECT: error holds the atomic_bool member "b", cannot be constructed or assigned
// MSL 2.6: atomics are not copyable, so a struct with an atomic_bool member is not constructed or assigned.
#include <metal_stdlib>
using namespace metal;
struct S { atomic_bool b; uint n; };
kernel void k(device S* p [[buffer(0)]]) { p[2] = S{true, 7u}; }
