// EXPECT: error the braced list of "p" reads it
// A function taking the variable by reference reads it too.
struct P { uint a; uint b; };
static uint first(thread const P &p) { return p.a; }
kernel void self_list_reference_call_rejected(device uint *o [[buffer(0)]]) {
	uint x = o[0];
	P p = { x, first(p) }; o[1] = p.b;
}
