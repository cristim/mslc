// EXPECT: error points at atomics
// An atomic_bool element is not stepped; only the atomic functions write it (MSL 6.16).
#include <metal_stdlib>
using namespace metal;
kernel void atomic_bool_element_step_rejected(device atomic_bool* f [[buffer(0)]]) { ++f[0]; }
