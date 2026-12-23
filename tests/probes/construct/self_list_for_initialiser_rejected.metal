// EXPECT: error the braced list of "p" reads it
// A for initialiser is a local too.
struct P { uint a; uint b; };
kernel void self_list_for_initialiser_rejected(device uint *o [[buffer(0)]]) {
	uint x = o[0];
	for (P p = { x, p.a }; o[1] == 0u;) { o[1] = p.b; }
}
