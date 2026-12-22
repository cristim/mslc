// EXPECT: OpIsNan %v2bool/%v3bool/%v4bool, OpSelect of the same width, for uchar4 ushort3 long2 uint2
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* o [[buffer(0)]], device float* f [[buffer(1)]], device half* h [[buffer(2)]]) {
uchar4 c = uchar4(float4(f[0],f[1],f[2],f[3])); o[0]=c.x; ushort3 s = ushort3(half3(h[0],h[1],h[2])); o[1]=s.y; long2 l = long2(float2(f[4],f[5])); o[2]=int(l.x); uint2 u = uint2(float2(NAN,f[6])); o[3]=int(u.x);
}
