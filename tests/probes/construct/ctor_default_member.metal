// EXPECT: valid
// DISASM: OpConstant %uint 501
// DISASM: OpFunctionCall
// A member a constructor leaves out, and a member or element of a struct without one, is built by its default
// constructor. clang++ -std=c++17 gives 501 501 7501 501 501 for o[0..4].
struct A { uint x; A() : x(501u) {} A(uint a) : x(a) {} };
struct B { A a; };
struct C { A a; uint n; C(uint q) : n(q) {} };
struct D { A a; D() {} };
template <typename T> struct E { T a; uint n; template <typename U> E(U q) : n(uint(q)) {} };
kernel void ctor_default_member(device uint *o [[buffer(0)]]) {
	B b;
	B two[2];
	C c(2u);
	D d;
	E<A> e(3u);
	o[0] = b.a.x;
	o[1] = two[1].a.x;
	o[2] = 7000u + c.a.x;
	o[3] = d.a.x + D().a.x + D{}.a.x - 1002u;
	o[4] = e.a.x;
}
