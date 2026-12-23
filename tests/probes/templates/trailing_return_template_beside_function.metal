// EXPECT: valid
// DISASM: OpFMul %float
// DISASM: OpConstant %float 2.5
//
// A function template with a "-> decltype(c)" return type beside a function of its name: the call with a float
// takes the template, whose instance multiplies.
#include <metal_stdlib>
using namespace metal;
template <typename T> auto conv(T c) -> decltype(c) { return c * 2.5f; }
float conv(float3 c) { return c.x; }
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = conv(float(i)); }
