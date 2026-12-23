// EXPECT: error the braced list of "q" reads it
// A nested ternary arm inside a braced list reading q.
struct P { uint a; uint b; };
struct Q { P p; };
kernel void self_list_nested_ternary_rejected(device uint *o [[buffer(0)]]) {
	uint x = o[0];
	Q q = { x > 1u ? P{ x, q.p.a + 1u } : P{ 0u, 0u } }; o[1] = q.p.b;
}
