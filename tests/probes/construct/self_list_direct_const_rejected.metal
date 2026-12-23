// EXPECT: error the braced list of "p" reads it
// The same without "=", on a const local.
struct P { uint a; uint b; };
kernel void self_list_direct_const_rejected(device uint *o [[buffer(0)]]) {
	uint x = o[0];
	const P p{ x, p.a + 1u }; o[1] = p.b;
}
