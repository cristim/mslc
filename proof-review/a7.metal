// EXPECT valid: named constants out of range on 3D (z only) and array: no ConstOffset, exactly two OpFDiv; in range named int3 is ConstOffset
#include <metal_stdlib>
using namespace metal;
constant int3 far = int3(0, 0, 9); constant int3 near = int3(-8, 7, 0); constant int2 low = int2(-9, 0);
kernel void k(texture3d<float> v [[texture(0)]], texture2d_array<float> a [[texture(1)]], sampler s [[sampler(0)]], device float4* o [[buffer(0)]]) {
  constexpr sampler e(mip_filter::none);
  o[0] = v.sample(s, float3(0.5f), level(1.5f), far);
  o[1] = v.sample(s, float3(0.5f), level(1.5f), near);
  o[2] = a.sample(e, float2(0.5f), 1u, level(2), low);
}
