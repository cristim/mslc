// EXPECT: valid
// DISASM: OpStore
// Qualified calls (metal::, ::, namespace) do not name the local being initialised.
struct P { uint a; uint b; };
static uint p(uint v) { return v + 5u; }
namespace N { static uint q(uint v) { return v + 7u; } }
kernel void self_list_qualified_calls_valid(device uint *o [[buffer(0)]]) {
	uint x = o[0];
	uint2 max = { x, metal::max(x, 9u) };
	P p = { x, ::p(x) };
	P q = { x, N::q(x) };
	o[1] = max.y + p.b + q.b;
}
