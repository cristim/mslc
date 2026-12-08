// EXPECT: valid
// DISASM: OpConvertFToU
// Apple accepts a float array index to sample and read (C++ implicit float to uint, truncating).
#include <metal_stdlib>
using namespace metal;
fragment float4 hit(texture2d_array<float> t [[texture(0)]], sampler s [[sampler(0)]]) {
  return t.sample(s, float2(0.5), 1.7f) + t.read(uint2(0, 0), 1.5f);
}
