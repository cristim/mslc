// EXPECT: error expected '(' or '{' after a member name
// A member name in an initialiser list needs its value.
struct S { uint a; uint b; S(uint x) : a, b(x) {} };
kernel void ctor_brace_missing_delimiter_rejected(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = s.a;
}
