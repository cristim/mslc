// EXPECT: error, quickly: a struct that contains itself
#include <metal_stdlib>
using namespace metal;
struct A { A a; A b; A c; A d; A e; };
kernel void k(A a, device float* o [[buffer(0)]]) { o[0] = 1; }
