// EXPECT: valid
// DISASM-MATCH: OpExtInst %int %[0-9]+ SClamp
// read(sampler, int coord) takes a uint scalar by conversion.
#include <metal_stdlib>
using namespace metal;
constexpr sampler s;
kernel void k(texture1d<float> t [[texture(0)]], device float4* o [[buffer(0)]], uint i [[thread_position_in_grid]])
{ o[i] = t.read(s, i); }
