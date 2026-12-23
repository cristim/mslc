// EXPECT: error unexpected , "," in an expression
#include <metal_stdlib>
using namespace metal;
uint g(uint a, uint b) { return a; }
template <typename... Ts> uint f(Ts... xs) { return g(1u, , xs...); }
kernel void parameter_pack_empty_argument_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[0] = f(i); }
