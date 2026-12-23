// EXPECT: error a parameter pack of more than 256 elements
#include <metal_stdlib>
using namespace metal;
template <typename... Ts> uint f(Ts... xs) { return f(xs..., xs...); }
kernel void parameter_pack_growth_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[0] = f(i); }
