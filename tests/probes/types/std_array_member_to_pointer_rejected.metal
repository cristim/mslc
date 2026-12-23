// EXPECT: error is a metal::array, a class
// MSL 2.12.1, C++17 [conv.array]: array<T, N> is a class and converts to no pointer.
#include <metal_stdlib>
using namespace metal;
struct Q { array<uint, 3> a; };
struct S { uint f(thread uint *a) { return a[0]; } };
kernel void k(device uint *o [[buffer(0)]]) { Q q = {}; S s; o[0] = s.f(q.a); }
