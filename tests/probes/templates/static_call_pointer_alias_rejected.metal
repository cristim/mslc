// EXPECT: error has no static member, member type or enumerator named "f"
// Refs #555. A pointer to T has no members.
#include <metal_stdlib>
using namespace metal;
struct S { static uint f(uint a) { return a + 5u; } };
template <typename T> uint g(uint a) { using P = thread T*; return P::f(a); }
kernel void m(device uint* o [[buffer(0)]]) { o[0] = g<S>(o[1]); }
