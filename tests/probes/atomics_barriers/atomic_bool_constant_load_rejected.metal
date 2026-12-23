// EXPECT: error points into the constant address space
// Metal has no atomic function for constant memory (MSL 6.16).
#include <metal_stdlib>
using namespace metal;
kernel void atomic_bool_constant_load_rejected(constant atomic_bool* f [[buffer(0)]], device uint* out [[buffer(1)]])
{
    out[0] = atomic_load_explicit(f, memory_order_relaxed) ? 1u : 0u;
}
