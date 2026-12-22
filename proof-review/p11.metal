// EXPECT error: a pointer local to const given to a parameter that writes
#include <metal_stdlib>
using namespace metal;
void f(thread float* p) { *p = 1.0f; }
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]])
{ float x = 1; const thread float* p = &x; f(p); o[0] = x; }
