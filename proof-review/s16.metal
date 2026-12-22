// EXPECT: valid, and same as master: pointer arithmetic is not captured by a user operator on a struct of one pointer
#include <metal_stdlib>
using namespace metal;
struct It { device float* p; };
static float operator+(It it, int i) { return it.p[i]; }
kernel void k(device float* o [[buffer(0)]]) { *(o + 1) = 1; }
