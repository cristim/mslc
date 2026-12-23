// EXPECT: valid
// Every deinterleave overload of MSL 6.4: ushort, uint and ulong into a two-component vector of half the width.
// DISASM-MATCH: OpCompositeConstruct %v2uchar
// DISASM-MATCH: OpCompositeConstruct %v2ushort
// DISASM-MATCH: OpCompositeConstruct %v2uint
// DISASM-MATCH: OpBitcast %v2uint
#include <metal_stdlib>
using namespace metal;
kernel void k(device uchar2* c [[buffer(0)]], device ushort2* s [[buffer(1)]], device uint2* i [[buffer(2)]],
    device const ushort* a [[buffer(3)]], device const uint* b [[buffer(4)]], device const ulong* d [[buffer(5)]]) {
    c[0] = deinterleave(a[0]);
    s[0] = deinterleave(b[0]);
    i[0] = metal::deinterleave(d[0]);
}
