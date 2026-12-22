// EXPECT valid, o[0] = 4: a pointer to a single variable forwarded to a nested helper
#include <metal_stdlib>
using namespace metal;
void add(thread float* p, float v) { *p += v; }
void nested(thread float* p) { add(p, 1.0f); add(p, 2.0f); }
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]])
{ float x = 1; nested(&x); o[0] = x; }
