// EXPECT: error points at atomics
// An atomic_bool element is written by atomic_store_explicit only (MSL 6.16).
#include <metal_stdlib>
using namespace metal;
kernel void atomic_bool_element_plain_write_rejected(device atomic_bool* f [[buffer(0)]]) { f[0] = true; }
