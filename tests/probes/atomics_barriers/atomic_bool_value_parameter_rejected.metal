// EXPECT: error takes or returns an atomic_bool by value
// MSL 2.6: atomics are not copyable, so there is no atomic_bool value.
#include <metal_stdlib>
using namespace metal;
uint f(atomic_bool a) { return 1u; }
kernel void k(device uint* o [[buffer(0)]]) { o[0] = 1u; }
