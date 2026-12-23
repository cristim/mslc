// EXPECT: error names a parameter pack that is not expanded here
// A fold needs parentheses of its own inside a call's.
#include <metal_stdlib>
using namespace metal;
namespace N { template <typename T> uint one(T x) { return x; } }
template <typename... Ts> uint f(Ts... xs) { return N::one<uint>(xs + ...); }
kernel void parameter_pack_fold_in_call_parentheses_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[0] = f(i, i); }
