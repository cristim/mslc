// EXPECT: error whether the "<" after "m" compares or opens a template argument list is not decided
// Refs #552: a parameter named like a member template once split its argument list (clang++: 342).
#include <metal_stdlib>
using namespace metal;
struct S { uint z; template <int A, int B> uint m(uint x) const { return x * uint(A) + uint(B) + z; } };
uint g(uint a, uint b) { return a * 10u + b; }
template <typename... Ts> uint f(S s, uint m, Ts... xs) { return g(s.m<10, 2>(xs)...) + m; }
kernel void parameter_pack_member_angle_rejected(device uint *o [[buffer(0)]]) { S s; s.z = 0u; o[0] = f(s, 1u, 1u, 2u); }
