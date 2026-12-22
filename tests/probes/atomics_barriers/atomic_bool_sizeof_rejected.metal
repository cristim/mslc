// EXPECT: error the size of atomic_bool is not lowered
// MSL 2.6 does not state the size of atomic_bool.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_bool_sizeof_rejected(device uint* out [[buffer(0)]])
{
    out[0] = sizeof(atomic_bool);
}
