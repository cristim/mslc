// EXPECT: valid
// DISASM-MATCH: OpULessThan %
// DISASM: OpUGreaterThanEqual
// Every comparison between pointer locals, against a pointer that is below, equal to and above.
#include <metal_stdlib>
using namespace metal;
kernel void pointer_local_compare(device const float* in [[buffer(0)]], device float* out [[buffer(1)]],
                                  uint gid [[thread_position_in_grid]])
{
    device const float* mid = in + 8;
    device const float* p = in + (gid % 3) * 8;
    float r = 0.0f;
    r += (p < mid) ? 1.0f : 0.0f;
    r += (p <= mid) ? 2.0f : 0.0f;
    r += (p > mid) ? 4.0f : 0.0f;
    r += (p >= mid) ? 8.0f : 0.0f;
    r += (p == mid) ? 16.0f : 0.0f;
    r += (p != mid) ? 32.0f : 0.0f;
    out[gid] = r + in[gid];
}
