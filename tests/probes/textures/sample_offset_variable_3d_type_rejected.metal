// EXPECT: error the offset of sample has to be an int3
#include <metal_stdlib>
using namespace metal;
kernel void k(texture3d<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]],
              device float4* o [[buffer(1)]]) {
  o[0] = a.sample(s, float3(0.25), q);
}
