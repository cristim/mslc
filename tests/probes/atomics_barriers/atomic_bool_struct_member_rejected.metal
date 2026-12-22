// EXPECT: error atomic_bool member
// A struct's layout needs the size of atomic_bool, which MSL 2.6 does not state.
#include <metal_stdlib>
using namespace metal;
struct S { atomic_bool f; };
kernel void atomic_bool_struct_member_rejected(device uint* out [[buffer(0)]])
{
    threadgroup S s;
    out[0] = 0u;
}
