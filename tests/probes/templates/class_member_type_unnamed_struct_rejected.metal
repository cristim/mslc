// EXPECT: error a typedef, alias or enum in an unnamed struct is not lowered
// Refs #416
#include <metal_stdlib>
using namespace metal;
typedef struct { typedef float C; float v; } U;
kernel void k(device float* out [[buffer(0)]]) { U u; u.v = 1.0f; out[0] = u.v; }
