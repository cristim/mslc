// EXPECT: uint2(float2) and ushort2(half2) texel coordinates and the switch selector are guarded
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* o [[buffer(0)]], device float* f [[buffer(1)]], device half* h [[buffer(2)]], texture2d<float, access::read> t [[texture(0)]]) {
o[0]=int(t.read(uint2(float2(f[0],f[1]))).x); switch (int(f[2])) { case 0: o[1]=4; break; default: o[1]=5; }
}
