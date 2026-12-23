// EXPECT: valid
// DISASM: OpFunctionCall
// DISASM-NOT: OpConstant %uint 500
// A prvalue of the class runs no copy constructor; a delegating initialiser in braces, a C-style cast and a for
// header construct too. clang++ -std=c++17 gives 2 7 8 6 for o[0..3].
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 1u) {} };
struct S { uint a; S(uint x) : S{x, 4u} {} S(uint x, uint y) : a(x + y) {} };
struct A { uint x; A() : x(500u) {} A(uint a) : x(a) {} };
kernel void ctor_copy_prvalue_and_other_forms(device uint *o [[buffer(0)]]) {
	Q q;
	q.a = 1u;
	Q f((Q(Q(q))));
	o[0] = f.a;
	o[1] = S(3u).a;
	o[2] = ((S)4u).a;
	for (A a{6u}; a.x < 7u; a.x += 1u) {
		o[3] = a.x;
	}
}
