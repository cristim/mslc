// EXPECT: valid
// Each step form moves the pointer the right way: p++, p--, ++p, --p, += and -=.
#include <metal_stdlib>
using namespace metal;
kernel void pointer_local_steps(device const float* in [[buffer(0)]], device float* out [[buffer(1)]],
                                uint gid [[thread_position_in_grid]])
{
    device const float* p = in + 20 + gid % 4;
    p--;
    float a = *p;
    --p;
    float b = *p;
    p -= 2;
    float c = *p;
    ++p;
    float d = p[0];
    p++;
    p += 3;
    out[gid] = a + 2.0f * b + 3.0f * c + 5.0f * d + 7.0f * *p;
}
