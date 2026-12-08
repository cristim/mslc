// EXPECT: valid
// divide is a plain OpFDiv, bare or under fast:: and precise::, scalar and vector, float and half.
// DISASM-MATCH: OpFDiv %v3half
// DISASM-MATCH: OpFDiv %float
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], device const float* a [[buffer(1)]],
    device half3* h [[buffer(2)]], uint t [[thread_position_in_grid]]) {
    h[t] = divide(h[t], half3(2.0h));
    o[t] = divide(a[t], 3.0f) + fast::divide(a[t], 5.0f) + precise::divide(a[t], 7.0f);
}
