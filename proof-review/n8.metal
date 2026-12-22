// EXPECT error the pointer member itself is const
#include <metal_stdlib>
using namespace metal;
struct S { device float *const p; float v; };
kernel void s8(device S *s [[buffer(0)]], device float *o [[buffer(1)]])
{ s->p = o; }
