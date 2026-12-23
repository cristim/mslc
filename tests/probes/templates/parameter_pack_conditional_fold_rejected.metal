// EXPECT: error names a parameter pack that is not expanded here
#include <metal_stdlib>
using namespace metal;
template <typename... Ts> uint f(Ts... xs) { return (xs ? ...); }
kernel void parameter_pack_conditional_fold_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[0] = f(i); }
