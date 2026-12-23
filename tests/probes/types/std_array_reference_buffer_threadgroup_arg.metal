// EXPECT: valid
// A threadgroup array<T, N> member selects threadgroup array<T, N>& over device array<T, N>&.
#include <metal_stdlib>
using namespace metal;
struct S { array<uint, 4> a; };
static void f(device array<uint, 4> &r) { r[0] = 1; }
static void f(threadgroup array<uint, 4> &r) { r[0] = 2; }
kernel void k(device uint *o [[buffer(0)]]) { threadgroup S s; f(s.a); o[0] = s.a[0]; }
