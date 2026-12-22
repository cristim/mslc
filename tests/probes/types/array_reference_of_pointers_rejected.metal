// EXPECT: error of pointers, references, textures, samplers or array<T, N>
// MSL 2.12.1.3, C++17: only arrays of values are lowered.
#include <metal_stdlib>
using namespace metal;
static uint h(thread uint *(&a)[4]) { return 1; }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; }
