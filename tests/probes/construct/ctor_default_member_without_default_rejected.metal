// EXPECT: error no matching function for call to "A::A"
// clang++: the implicit default constructor of B is deleted.
struct A { uint x; A(uint a) : x(a) {} A(uint a, uint b) : x(a + b) {} };
struct B { A a; };
kernel void ctor_default_member_without_default_rejected(device uint *o [[buffer(0)]]) {
	B b;
	o[0] = b.a.x;
}
