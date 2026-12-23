// EXPECT: error whether the "<" after "count" compares or opens a template argument list is not decided
// Refs #552: this "<" compares, though a template "count" is visible.
#include <metal_stdlib>
using namespace metal;
struct S { uint count; };
template <int A, int B> uint count(uint a) { return a; }
uint g(bool a, bool b, bool c) { return uint(a) * 4u + uint(b) * 2u + uint(c); }
template <typename... Ts> uint f(S s, uint lim, Ts... xs) { return g(s.count < 4u, lim > (xs)...); }
kernel void parameter_pack_compare_field_rejected(device uint *o [[buffer(0)]]) { S s; s.count = 1u; o[0] = f(s, 2u, 1u, 3u); }
