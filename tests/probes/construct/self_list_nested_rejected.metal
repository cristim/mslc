// EXPECT: error the braced list of "q" reads it
// Values are counted through nested lists.
struct P { uint a; uint b; };
struct Q { P p; uint c; };
kernel void self_list_nested_rejected(device uint *o [[buffer(0)]]) {
	uint x = o[0];
	Q q = { { x, 2u }, q.p.a }; o[1] = q.c;
}
