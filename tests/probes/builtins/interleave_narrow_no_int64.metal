// EXPECT: valid
// The uchar and ushort pairs need no 64-bit integers.
// DISASM-NOT: OpCapability Int64
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], device const ushort* s [[buffer(1)]], device uchar2* c [[buffer(2)]]) {
    o[0] = interleave(s[0], s[1]);
    c[0] = deinterleave(s[2]);
}
