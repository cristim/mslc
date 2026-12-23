// EXPECT: error the braced list of "p" reads it
// Direct initialisation from a typed braced list elides the temporary in C++17.
struct P { uint a; uint b; };
kernel void self_list_typed_paren_rejected(device uint *o [[buffer(0)]]) {
	uint x = o[0];
	P p(P{ x, p.a + 1u }); o[1] = p.b;
}
