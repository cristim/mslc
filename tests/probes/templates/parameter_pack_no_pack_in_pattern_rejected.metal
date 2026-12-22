// EXPECT: error a pack expansion names no parameter pack
#include <metal_stdlib>
using namespace metal;
uint g(uint a) { return a; }
template <typename... Ts> uint f(Ts... xs) { return g(1u...); }
kernel void parameter_pack_no_pack_in_pattern_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[0] = f(i); }
