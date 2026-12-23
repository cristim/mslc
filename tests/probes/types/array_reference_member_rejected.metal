// EXPECT: error is a row of an array or an array member
// MSL 2.12.1.3, C++17: C++ binds an array member; mslc does not yet.
#include <metal_stdlib>
using namespace metal;
struct Q { uint a[3]; };
static uint h(thread uint (&a)[3]) { return a[0]; }
kernel void k(device uint *o [[buffer(0)]]) { Q q; q.a[0] = 4; o[0] = h(q.a); }
