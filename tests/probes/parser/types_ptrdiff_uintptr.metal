// EXPECT: valid
// DISASM: OpTypeInt 64 1
// DISASM: OpTypeInt 64 0
#include <metal_stdlib>
using namespace metal;
kernel void types_ptrdiff_uintptr(device long *o [[buffer(0)]], device ulong *u [[buffer(1)]]) {
    ptrdiff_t d = -3;
    intptr_t i = -4;
    uintptr_t p = 5;
    o[0] = d + i;
    u[0] = p;
    u[1] = sizeof(ptrdiff_t);
}
