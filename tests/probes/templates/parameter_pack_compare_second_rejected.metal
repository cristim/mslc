// EXPECT: error whether the "<" after "count" compares or opens a template argument list is not decided
// Refs #552: this "<" compares, though a template "count" is visible.
#include <metal_stdlib>
using namespace metal;
struct S { uint count; };
template <int A, int B> uint count(uint a) { return a; }
uint g(bool a, bool b, bool c) { return uint(a) * 4u + uint(b) * 2u + uint(c); }
template <typename... Ts> uint f(uint lim, Ts... xs) { uint a = 1u, count = 1u; return g(count < 4u, lim > (xs)...); }
kernel void parameter_pack_compare_second_rejected(device uint *o [[buffer(0)]]) { o[0] = f(2u, 1u, 3u); }
