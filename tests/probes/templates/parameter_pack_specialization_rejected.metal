// EXPECT: error is of a function template with a parameter pack
#include <metal_stdlib>
using namespace metal;
template <typename... Ts> uint f(Ts... xs) { return 1; }
template <> uint f<uint>(uint x) { return 2; }
kernel void parameter_pack_specialization_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[0] = f(i); }
