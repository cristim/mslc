// EXPECT: valid
// Every interleave overload of MSL 6.4: two scalars or one two-component vector of uchar, ushort and uint,
// giving ushort, uint and ulong. A ulong is bitcast from its two words.
// DISASM-MATCH: OpUConvert %ushort
// DISASM-MATCH: OpBitcast %ulong
#include <metal_stdlib>
using namespace metal;
kernel void k(device ushort* o16 [[buffer(0)]], device uint* o32 [[buffer(1)]], device ulong* o64 [[buffer(2)]],
    device const uchar* c [[buffer(3)]], device const ushort* s [[buffer(4)]], device const uint* i [[buffer(5)]],
    device const uchar2* c2 [[buffer(6)]], device const ushort2* s2 [[buffer(7)]], device const uint2* i2 [[buffer(8)]]) {
    o16[0] = interleave(c[0], c[1]);
    o16[1] = interleave(c2[0]);
    o32[0] = interleave(s[0], s[1]);
    o32[1] = metal::interleave(s2[0]);
    o64[0] = interleave(i[0], i[1]);
    o64[1] = interleave(i2[0]);
}
