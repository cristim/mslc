// EXPECT: error does not accept a value of scoped enum metal::simd_vote
// Apple: no viable conversion from simd_vote to ulong; the conversion is explicit.
#include <metal_stdlib>
using namespace metal;
kernel void k(device ulong* out [[buffer(0)]])
{
    ulong x = simd_ballot(true);
    out[0] = x;
}
