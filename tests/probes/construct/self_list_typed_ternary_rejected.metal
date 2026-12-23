// EXPECT: error the braced list of "p" reads it
// A ternary arm that is a typed braced list reading p elides the temporary in C++17.
struct P { uint a; uint b; };
kernel void self_list_typed_ternary_rejected(device uint *o [[buffer(0)]]) {
	uint x = o[0];
	P p = x > 1u ? P{ x, p.a + 1u } : P{ 0u, 0u }; o[1] = p.b;
}
