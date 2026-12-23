// EXPECT: error a function parameter pack that is not the last parameter
#include <metal_stdlib>
using namespace metal;
template <typename... Ts> uint f(Ts... xs, uint y) { return y; }
kernel void parameter_pack_function_not_last_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[0] = f(i); }
