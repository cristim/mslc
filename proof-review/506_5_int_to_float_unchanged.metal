// EXPECT: no OpIsNan, no OpSelect: only int to float, float to half, int to int
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* o [[buffer(0)]], device float* f [[buffer(1)]], device half* h [[buffer(2)]]) {
f[0]=float(o[0]); h[0]=half(f[1]); h[1]=half(o[2]); o[1]=short(o[3]); f[2]=as_type<float>(o[4]); o[5]=as_type<int>(f[5]);
}
