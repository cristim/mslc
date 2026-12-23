// EXPECT: error [[function_constant]] on a struct field is lowered on
// mslc limit: a member is not gated by a function constant.
#include <metal_stdlib>
using namespace metal;
constant bool fc [[function_constant(0)]];
struct S { texture2d<float> t [[texture(0), function_constant(fc)]]; };
kernel void k(S s, device float* o [[buffer(0)]]) { if (fc) o[0] = s.t.read(uint2(0)).x; }
