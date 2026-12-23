// EXPECT: valid
// DISASM: OpFunctionCall
// Whether one argument is a copy is told by the type of its value: a call of a template or of an overloaded
// function, and a class whose constructor template takes a value or a const reference. clang++ -std=c++17 gives
// 3 2 1 1 for o[0..3].
struct V { uint x; V(uint a) : x(a) {} };
template <typename T> T id(T a) { return a; }
struct H { V v; H(V p) : v(id(p)) {} };
struct Q { uint a; };
Q f(uint x) { Q q; q.a = x; return q; }
float f(float x) { return x + 1.0f; }
struct S { uint x; S(float a) : x(uint(a) - 1u) {} };
struct W { uint x; W() {} template <typename U> W(U a) : x(507u) {} };
struct J { W w; J(W q) : w(q) {} };
kernel void ctor_copy_of_call_result(device uint *o [[buffer(0)]]) {
	H h(V(3u));
	S s(f(2.0f));
	W w;
	w.x = 1u;
	J j(w);
	W copy(w);
	o[0] = h.v.x;
	o[1] = s.x + S(f(2.0f)).x - 2u;
	o[2] = j.w.x;
	o[3] = copy.x;
}
