// EXPECT: error the braced list of the member "p"
// A later member of an aggregate reads an earlier one.
struct P { uint a; uint b; };
struct S { P p; S(uint x) : p{x, p.a + 1u} {} };
kernel void ctor_brace_self_aggregate_rejected(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = 1u;
}
