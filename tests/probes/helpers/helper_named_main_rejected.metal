// EXPECT: error a function that is not an entry point cannot be called "main"
// MSL 1.5.4, also where nothing calls it.
#include <metal_stdlib>
using namespace metal;
float main(float x) { return x; }
kernel void k(device float *o [[buffer(0)]]) { o[0] = 1; }
