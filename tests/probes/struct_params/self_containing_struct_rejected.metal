// EXPECT: error needs an explicit address space
// A struct that contains itself holds no resource, and is refused as before (quickly).
#include <metal_stdlib>
using namespace metal;
struct A { A a; A b; A c; A d; A e; };
kernel void k(A a, device float* o [[buffer(0)]]) { o[0] = 1; }
