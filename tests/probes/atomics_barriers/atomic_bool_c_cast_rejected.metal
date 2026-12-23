// EXPECT: error a value of atomic_bool cannot be constructed
// MSL 2.6: atomics are not copyable, so there is no atomic_bool value.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]]) { o[0] = (atomic_bool)o[1]; }
