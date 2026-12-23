// EXPECT: error "n" is both a capture and a parameter of a lambda
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) { uint n = 1; auto f = [n](auto n) { return n; }; o[0] = f(2u); }
