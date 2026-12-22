// EXPECT valid; component i has SpecId 1048584 + i in that order in the composite, and the defined id is 131074.
#include <metal_stdlib>
using namespace metal;
constant int4 v [[function_constant(2)]];
constant int s [[function_constant(0)]];
kernel void k(device int* out [[buffer(0)]]) { out[0] = v.x; out[1] = v.w; out[2] = is_function_constant_defined(v); out[3] = s; }
