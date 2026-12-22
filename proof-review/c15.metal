// EXPECT valid in Metal (bool to float); record any refusal.
#include <metal_stdlib>
using namespace metal;
constant float s [[function_constant(0)]];
constant float f = is_function_constant_defined(s);
kernel void k(device float* out [[buffer(0)]]) { out[0] = f; }
