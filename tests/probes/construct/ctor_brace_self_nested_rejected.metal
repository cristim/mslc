// EXPECT: error the braced list of the member "p"
// Values are counted through nested lists.
struct P { float2 v; float y; };
struct S { P p; S(uint x) : p{{float(x), 1.0f}, p.v.x + 1.0f} {} };
kernel void ctor_brace_self_nested_rejected(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = 1u;
}
