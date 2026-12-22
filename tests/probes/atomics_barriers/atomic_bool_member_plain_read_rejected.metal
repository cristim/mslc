// EXPECT: error cannot be used as an ordinary value or place
// An atomic member is not a bool; only the atomic functions read it (MSL 6.16).
#include <metal_stdlib>
using namespace metal;
struct S { atomic_bool b; };
kernel void atomic_bool_member_plain_read_rejected(device S* s [[buffer(0)]], device uint* out [[buffer(1)]])
{
    bool a = s->b;
    out[0] = a ? 1u : 0u;
}
