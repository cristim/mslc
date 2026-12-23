// EXPECT: error the braced list of "p" reads it
// [dcl.init.list]/4: C++ reads the stored p.a.
struct P { uint a; uint b; };
kernel void self_list_aggregate_rejected(device uint *o [[buffer(0)]]) {
	uint x = o[0];
	P p = { x, p.a + 1u }; o[1] = p.b;
}
