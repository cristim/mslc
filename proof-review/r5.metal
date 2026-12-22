// EXPECT error (address of a texture member through a cast)
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> t; float v; };
kernel void k(device uint* a [[buffer(0)]]) { device ulong* p = (device ulong*)&((device R*)a)->t; a[0] = uint(p[0]); }
