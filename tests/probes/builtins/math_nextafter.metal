// EXPECT: valid
// nextafter steps the bits of x one place toward y. A half goes through PackHalf2x16, so no 16-bit integer.
// DISASM-MATCH: OpBitcast %v4uint %
// DISASM-MATCH: PackHalf2x16
// DISASM-MATCH: UnpackHalf2x16
// DISASM-NOT: OpCapability Int16
#include <metal_stdlib>
using namespace metal;
kernel void math_nextafter(
    device const float4* f [[buffer(0)]],
    device const half4* h [[buffer(1)]],
    device float4* fout [[buffer(2)]],
    device half4* hout [[buffer(3)]],
    uint i [[thread_position_in_grid]])
{
    float4 a = f[i];
    fout[i] = nextafter(a, a.wzyx) + float4(nextafter(a.x, 1.0f)) + metal::fast::nextafter(a, float4(0.0f));
    hout[i] = nextafter(h[i], half4(1.0h)) + half4(nextafter(h[i].x, h[i].y));
}
