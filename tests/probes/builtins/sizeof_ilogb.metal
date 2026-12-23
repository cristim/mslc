// EXPECT: valid
// ilogb returns int or an int vector, so a half scalar is 4 and a half3 16.
// DISASM: %ulong_4
// DISASM: %ulong_16
// DISASM-NOT: %ulong_2
// DISASM-NOT: %ulong_8
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], device const half* h [[buffer(1)]], device const half3* h3 [[buffer(2)]]) {
    o[0] = sizeof(ilogb(h[0]));
    o[1] = sizeof(ilogb(h3[0]));
}
