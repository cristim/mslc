// EXPECT: error a scalar initializer list needs a scalar value
// Apple copies the array; mslc takes it for the array's first element and refuses it.
#include <metal_stdlib>
using namespace metal;
struct Q { array<int, 2> a; int s; };
kernel void k(device int *o [[buffer(0)]]) { array<int, 2> y{1, 2}; Q q{y, 3}; o[0] = q.s; }
