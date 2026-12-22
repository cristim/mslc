// EXPECT valid: one helper in vertex and fragment stages, null test and write, four levels deep; vertex words 0-7 at offset 0, fragment words at offset 32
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
