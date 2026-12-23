// EXPECT: error call to "f" is ambiguous
// Both are deducible from the other, and neither has a function parameter pack.
#include <metal_stdlib>
using namespace metal;
template <int I> uint f(uint x) { return 1; }
template <int... I> uint f(uint x) { return 2; }
kernel void parameter_pack_ambiguous_without_function_pack_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[0] = f<1>(i); }
