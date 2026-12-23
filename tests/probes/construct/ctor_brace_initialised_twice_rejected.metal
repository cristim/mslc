// EXPECT: error is initialised twice
// C++17 [class.base.init]/5: one initialiser for each member.
struct S { uint a; S(uint x) : a{x}, a(x) {} };
kernel void ctor_brace_initialised_twice_rejected(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = s.a;
}
