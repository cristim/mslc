// EXPECT: valid
// An int beside a half is a half: ilogb, fast::ilogb and precise::ilogb of a float are all int.
// DISASM: %ulong_2
// DISASM-NOT: %ulong_4
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], device const float* f [[buffer(1)]]) {
    o[0] = sizeof(ilogb(f[0]) * 1.0h);
    o[1] = sizeof(fast::ilogb(f[0]) * 1.0h);
    o[2] = sizeof(precise::ilogb(f[0]) * 1.0h);
}
