// EXPECT: valid
// cristim/mslc#514: one helper in vertex, fragment and compute, four helpers deep, one more emission for each.
// REFLECT: "texture_flags": { "push_constant_offset": 32,
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_40[^0-9]
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_2[^0-9]
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_127[^0-9]
#include <metal_stdlib>
using namespace metal;
void l1(texture2d<float, access::write> t) { if (!is_null_texture(t)) t.write(float4(0.5), uint2(0)); }
void l2(texture2d<float, access::write> t) { l1(t); }
void l3(thread texture2d<float, access::write>& t) { l2(t); }
void l4(texture2d<float, access::write> t) { l3(t); }
struct V { float4 p [[position]]; };
vertex V v(texture2d<float, access::write> a [[texture(40)]]) { l4(a); V r; r.p = float4(0); return r; }
fragment float4 f(texture2d<float, access::write> a [[texture(2)]]) { l4(a); l1(a); return float4(1); }
kernel void k(texture2d<float, access::write> a [[texture(127)]]) { l2(a); }
