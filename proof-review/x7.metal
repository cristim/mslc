// EXPECT valid : one helper called from a vertex and a fragment function, called in a loop and in both branches
#include <metal_stdlib>
using namespace metal;
static bool r(constant bool2* p, uint i) { return p[i].x != p->y; }
struct V { float4 p [[position]]; };
vertex V x7v(constant bool2* a [[buffer(0)]], uint i [[vertex_id]]) { V v; v.p = float4(r(a, i) ? 1.0 : 0.0); return v; }
fragment float4 x7f(constant bool2* a [[buffer(0)]], V v [[stage_in]])
{
	float s = 0;
	for (uint i = 0; i < 4u; ++i) { if (r(a, i)) { s += r(a + i, 1u) ? 1.0 : 2.0; } else { s -= r(&a[i], 2u) ? 1.0 : 2.0; } }
	return float4(s);
}
