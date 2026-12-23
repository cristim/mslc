// EXPECT: valid
// DISASM-MATCH: OpFMul %v4float
// REFLECT: { "name": "gain", "type": "float", "index": 0, "spec_id": 65536, "defined_spec_id": 131072 }
// REFLECT: { "name": "base", "type": "float4", "index": 1, "spec_id": 1048580,
//
// A derived vector constant read in a helper shared by a kernel, a vertex and a fragment function: the helper
// computes it, and each entry point's reflection lists the function constants under it.
#include <metal_stdlib>
using namespace metal;
constant float gain [[function_constant(0)]];
constant float4 base [[function_constant(1)]];
constant float4 scaled = base * gain;
static float4 tint(float4 x) { return x + scaled; }
struct V { float4 p [[position]]; };
kernel void k(device float4* out [[buffer(0)]]) { out[0] = tint(out[1]); }
vertex V vs(uint id [[vertex_id]]) { V o; o.p = tint(float4(float(id))); return o; }
fragment float4 fs(V in [[stage_in]]) { return tint(in.p); }
