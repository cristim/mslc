// EXPECT: error atomic_bool is lowered in threadgroup memory only
// MSL 2.6 states no size for atomic_bool, so mslc gives it no layout a host reads.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_bool_device_rejected(device atomic_bool* f [[buffer(0)]], device uint* out [[buffer(1)]])
{
    out[0] = atomic_load_explicit(f, memory_order_relaxed) ? 1u : 0u;
}
