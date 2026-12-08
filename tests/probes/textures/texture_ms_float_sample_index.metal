// EXPECT: valid
// Apple accepts a float sample index for read on a multisampled texture, like an array index.
// DISASM: OpConvertFToU
#include <metal_stdlib>
using namespace metal;
kernel void hit(texture2d_ms<float> a [[texture(0)]], device float4* o [[buffer(0)]]) { o[0] = a.read(uint2(0), 1.5); }
