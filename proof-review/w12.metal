// EXPECT valid: a pointer specialisation, a threadgroup one and the Metal index in one signature
#include <metal_stdlib>
using namespace metal;
void put(texture2d<float, access::write> t, thread float* v, threadgroup float* g, uint2 p) { t.write(float4(v[0], g[1], 0, 1), p); }
kernel void k(texture2d<float, access::write> a [[texture(6)]], uint2 p [[thread_position_in_grid]]) {
  float x[2] = { 0.1, 0.2 }; float y[3] = { 0.1, 0.2, 0.3 };
  threadgroup float g[2]; threadgroup float h[2];
  g[1] = 0.5; h[1] = 0.25;
  put(a, x, g, p); put(a, y, h, p);
}
