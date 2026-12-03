// EXPECT: valid
// DISASM-MATCH: OpDot %float %
// DISASM-MATCH: OpDot %half %
// DISASM-MATCH: OpFSub %v3float %
#include <metal_stdlib>
using namespace metal;
kernel void math_length_squared(
    device const float3* f [[buffer(0)]],
    device const half4* h [[buffer(1)]],
    device float* fout [[buffer(2)]],
    device half* hout [[buffer(3)]],
    uint i [[thread_position_in_grid]])
{
    fout[i] = length_squared(f[i]) + distance_squared(f[i], f[i + 1]);
    hout[i] = length_squared(h[i]) + distance_squared(h[i], h[i + 1]);
}
