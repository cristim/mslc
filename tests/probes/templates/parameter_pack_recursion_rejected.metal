// EXPECT: error template instantiation depth exceeds
#include <metal_stdlib>
using namespace metal;
template <typename... Ts> uint f(Ts... xs) { return f(xs..., 1u); }
kernel void parameter_pack_recursion_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[0] = f(i); }
