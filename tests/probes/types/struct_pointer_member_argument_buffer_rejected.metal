// EXPECT: error a pointer member ("t" of "M") to the argument buffer "T" (textures, samplers or [[id]] members) is not lowered
// MSL 2.13.1: an argument buffer behind a pointer member would need descriptors read from memory.
#include <metal_stdlib>
using namespace metal;
struct T { texture2d<float> d; };
struct M { device T *t; };
kernel void struct_pointer_member_argument_buffer_rejected(device float *o [[buffer(0)]], device M &m [[buffer(1)]])
{ o[0] = m.t->d.read(uint2(0)).x; }
