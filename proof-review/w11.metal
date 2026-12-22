// EXPECT error: recursion is still refused, with the recursion message
#include <metal_stdlib>
using namespace metal;
void ping(texture2d<float, access::write> t, uint n);
void pong(texture2d<float, access::write> t, uint n) { t.write(float4(0.5), uint2(n)); if (n > 0) ping(t, n - 1); }
void ping(texture2d<float, access::write> t, uint n) { pong(t, n); }
kernel void k(texture2d<float, access::write> a [[texture(0)]]) { ping(a, 3); }
