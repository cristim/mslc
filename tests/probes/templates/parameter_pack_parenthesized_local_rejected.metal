// EXPECT: error whether the "<" after "count" compares
#include <metal_stdlib>
using namespace metal;
template <typename T> uint count(T a) { return 1; }
template <typename... Ts> uint g(Ts... xs) { return sizeof...(Ts); }
template <typename... Ts> uint f(uint lim, Ts... xs) { uint (count) = 1u; return g(count < 4u, lim > (xs)...); }
kernel void parameter_pack_parenthesized_local_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[0] = f(i, 1u, 2u); }
