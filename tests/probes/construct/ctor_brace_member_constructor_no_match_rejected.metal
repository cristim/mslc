// EXPECT: error no matching function for call to
// No constructor of V takes three arguments.
struct V { uint v; V(uint a) : v{a} {} V(uint a, uint b) : v{a + b} {} };
struct S { V a; S(uint x) : a{x, x, x} {} };
kernel void ctor_brace_member_constructor_no_match_rejected(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = s.a.v;
}
