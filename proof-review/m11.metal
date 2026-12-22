// EXPECT valid, OpImageQueryLod only in the fragment entry point: one helper called from fragment, vertex and kernel
#include <metal_stdlib>
using namespace metal;
static float4 h(texture2d<float> a, sampler s, int2 off) { return a.sample(s, float2(0.25), bias(1.0), off) + a.sample(s, float2(0.25), off); }
struct V { float4 p [[position]]; };
vertex V v(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]]) { V o; o.p = h(a, s, q); return o; }
fragment float4 f(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]]) { return h(a, s, q); }
kernel void k(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = h(a, s, q); }
