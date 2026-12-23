// EXPECT: error the braced list of "p" reads it
// MSL 4+ (C++17) elides the temporary of a typed P{..}, so p.a is initialised before reading p.a.
struct P { uint a; uint b; };
kernel void self_list_typed_elided_rejected(device uint *o [[buffer(0)]]) {
	uint x = o[0];
	P p = P{ x, p.a + 1u }; o[1] = p.b;
}
