// EXPECT: error a lambda uses "n" of the enclosing function without capturing it
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) { uint n = 1; auto f = [](auto x) { return x + n; }; o[0] = f(2u); }
