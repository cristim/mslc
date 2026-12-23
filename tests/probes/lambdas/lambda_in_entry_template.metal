// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %float
//
// A lambda in an entry point template, which the parser instantiates itself.
#include <metal_stdlib>
using namespace metal;
template <typename T> kernel void k(device T *o [[buffer(0)]]) { auto f = [&](T y) { return o[1] + y; }; o[0] = f(T(2)); }
template [[host_name("k_float")]] kernel void k<float>(device float *o [[buffer(0)]]);
