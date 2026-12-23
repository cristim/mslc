// EXPECT: error no matching function
// A threadgroup array<T, N> member does not match device or constant array<T, N>& overloads.
#include <metal_stdlib>
using namespace metal;
struct S { array<uint, 4> a; };
static void f(device array<uint, 4> &r) { r[0] = 1; }
static void f(constant array<uint, 4> &r) { (void)r[0]; }
kernel void k(device uint *o [[buffer(0)]]) { threadgroup S s; f(s.a); o[0] = s.a[0]; }
