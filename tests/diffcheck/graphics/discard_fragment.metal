// RUN: vertex=vs fragment=fs cases=1 elems=2048
// DIFFCHECK-POSITION: pos
// DIFFCHECK-GEOMETRY: 3,2 27,7 9,29
// MSL 6.11.1.3: a discarded fragment keeps executing as a helper. Its neighbours in the quad see
// quad_is_helper_thread() turn true and still get derivatives; its buffer writes after the discard are dropped,
// the ones before stay. Every third column of pixels discards, so each such quad has a surviving neighbour.
#include <metal_stdlib>
using namespace metal;
struct VIn { float4 pos [[attribute(0)]]; };
struct VOut { float4 pos [[position]]; };
vertex VOut vs(VIn in [[stage_in]]) { VOut o; o.pos = in.pos; return o; }
static uint dropColumn(uint x) { if (x % 3u == 0u) { discard_fragment(); return 1u; } return 0u; }
fragment uint4 fs(VOut in [[stage_in]], device uint* log [[buffer(0)]]) {
	uint x = uint(in.pos.x), y = uint(in.pos.y);
	uint at = y * 32u + x;
	bool helperAtEntry = quad_is_helper_thread();
	if (!helperAtEntry) log[at] = 1u;
	uint dropped = dropColumn(x);
	log[1024u + at] = 2u + dropped;
	uint helper = quad_is_helper_thread() ? 1u : 0u;
	float dx = dfdx(in.pos.x * in.pos.x), dy = dfdy(in.pos.y * in.pos.y);
	return uint4(quad_shuffle_xor(helper, 1u), quad_shuffle_xor(helper, 2u), uint(dx), uint(dy));
}
