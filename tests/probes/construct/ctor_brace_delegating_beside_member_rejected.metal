// EXPECT: error a delegating initialiser must be the only one
// C++17 [class.base.init]/6.
struct S { uint a; S(uint x) : a{x} {} S() : a{0u}, S{1u} {} };
kernel void ctor_brace_delegating_beside_member_rejected(device uint *o [[buffer(0)]]) {
	S s;
	o[0] = s.a;
}
