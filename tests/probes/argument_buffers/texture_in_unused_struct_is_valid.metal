// EXPECT: valid
// A struct with a texture member is an argument buffer type; declaring one that nothing takes is not an error (Apple accepts it too).
#include <metal_stdlib>
using namespace metal;
struct S { texture2d<float> t; };
fragment float4 f(device float* p [[buffer(0)]]) {
  return float4(0.0);
}
