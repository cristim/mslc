// EXPECT: valid
// DIFFCHECK-RANGE: count 0 5
// Pointer locals walked to an end pointer: the comparison is of addresses.
#include <metal_stdlib>
using namespace metal;
float sumRange(device const float* begin, device const float* end)
{
    float total = 0.0;
    device const float* it = begin;
    while (it != end) {
        total += *it;
        ++it;
    }
    return total;
}
kernel void pointer_local_loop(device const float* in [[buffer(0)]], device float* out [[buffer(1)]],
                               constant uint& count [[buffer(2)]], device float* tgt [[buffer(3)]], uint gid [[thread_position_in_grid]])
{
    device const float* cursor = gid % 2 == 0 ? in : in + 4;
    out[gid] = sumRange(cursor, cursor + count);
    device float* target = tgt;
    for (uint i = 0; i < gid; ++i) {
        target += 2;
    }
    *target = out[gid];
}
