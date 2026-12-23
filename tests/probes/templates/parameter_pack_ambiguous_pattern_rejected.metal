// EXPECT: error call to "f" is ambiguous
// A parameter that is no pack does not deduce from a pack ([temp.deduct.type] p10).
#include <metal_stdlib>
using namespace metal;
template <typename T> uint f(T x) { return 1; }
template <typename... Ts> uint f(vec<Ts, 2>... x) { return 2; }
kernel void parameter_pack_ambiguous_pattern_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[0] = f(uint2(i)); }
