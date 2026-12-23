// EXPECT: error converts to no pointer: pass a built-in array
// MSL 2.12.1, C++17 [conv.array]: array<T, N> is a class and converts to no pointer. No one reference type is right here.
#include <metal_stdlib>
using namespace metal;
struct Q { array<uint, 3> a; };
static uint f(thread uint *a) { return a[0]; }
kernel void k(device uint *o [[buffer(0)]], device Q *q [[buffer(1)]]) { o[0] = f(q[0].a); }
