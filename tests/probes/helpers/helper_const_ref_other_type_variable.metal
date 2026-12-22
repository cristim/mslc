// An int variable is converted, so it goes in a variable of the call: 2 and 2.
// EXPECT: valid
// DISASM-MATCH: = OpBitcast %uint %[0-9]+[^=]+OpStore %[0-9]+ %[0-9]+[^=%]+%[0-9]+ = OpFunctionCall
#include <metal_stdlib>
using namespace metal;
uint add(const thread uint &a, thread uint &b) { b += 1u; return a + b - 1u; }
kernel void k(device uint *o [[buffer(0)]]) {
    int i = 1;
    uint s = 1u;
    o[0] = add(i, s) + 0u;
    o[1] = s;
}
