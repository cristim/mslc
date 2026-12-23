// EXPECT: error the braced list of "p" reads it
// The name in the list is the new p, not the outer one.
struct P { uint a; uint b; };
kernel void self_list_shadowed_rejected(device uint *o [[buffer(0)]]) {
	uint x = o[0];
	P p = { 7u, 8u }; { P p = { x, p.a + 1u }; o[1] = p.b; } o[2] = p.a;
}
