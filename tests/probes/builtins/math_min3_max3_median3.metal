// EXPECT: valid
// min3, max3 and median3 apply the min and max instructions twice; the f-prefixed forms are float only.
// Integers take SMin/UMin, floats NMin/NMax so a NaN is passed over as Metal does.
// DISASM-MATCH: OpExtInst %v4float %[0-9]+ NMax %
// DISASM-MATCH: OpExtInst %v4float %[0-9]+ NMin %
// DISASM-MATCH: OpExtInst %int %[0-9]+ SMin %
// DISASM-MATCH: OpExtInst %uint %[0-9]+ UMax %
// DISASM-NOT: OpFRem
#include <metal_stdlib>
using namespace metal;
kernel void math_min3(
    device const float4* f [[buffer(0)]],
    device const half* h [[buffer(1)]],
    device const int* n [[buffer(2)]],
    device const uint* u [[buffer(3)]],
    device float4* fout [[buffer(4)]],
    device half* hout [[buffer(5)]],
    device int* nout [[buffer(6)]],
    device uint* uout [[buffer(7)]],
    uint i [[thread_position_in_grid]])
{
    float4 a = f[i];
    fout[i] = fmin3(a, a.yzwx, a.zwxy) + fmax3(a, a.yzwx, 1.0f) + fmedian3(a, a.wzyx, a.zwxy) + median3(a, a, a);
    hout[i] = min3(h[i], h[i + 1], h[i + 2]) + fmedian3(h[i], h[i + 1], h[i + 2]);
    nout[i] = min3(n[i], n[i + 1], n[i + 2]) + median3(n[i], n[i + 1], n[i + 2]);
    uout[i] = max3(u[i], u[i + 1], u[i + 2]);
    fout[i + 1] = metal::fast::fmin3(a, a, a) + metal::precise::max3(a, a, a);
}
