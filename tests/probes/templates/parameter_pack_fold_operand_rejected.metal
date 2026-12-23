// EXPECT: error needs parentheses
#include <metal_stdlib>
using namespace metal;
template <typename... Ts> uint f(Ts... xs) { return (xs * 2 + ...); }
kernel void parameter_pack_fold_operand_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[0] = f(i); }
