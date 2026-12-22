// EXPECT: half(NAN) and -NAN are guarded; 1.5h and -1.5f converted without producing an unguarded NaN
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* o [[buffer(0)]], device float* f [[buffer(1)]], device half* h [[buffer(2)]]) {
o[0]=int(half(NAN)); o[1]=int(-NAN); o[2]=int(1.5h); o[3]=int(-1.5f); o[4]=int(0.0f/0.0f); o[5]=int(INFINITY);
}
