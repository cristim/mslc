// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %uint
// DISASM-MATCH: OpFunctionCall %float
//
// A lambda in a member function template and in a member function of a class template: a closure for each
// instance ([temp.inst]). clang++: s.plus(2u) is 5, uint(s.plus(1.5f)) is 4, a.run(4u) is 8, uint(b.run(2.5f))
// is 5.
#include <metal_stdlib>
using namespace metal;
struct S {
	uint base;
	template <typename T> T plus(T x) const { uint b = base; auto f = [=](T y) { return y + T(b); }; return f(x); }
};
template <typename T> struct Box {
	T run(T x) const { auto f = [](T y) { return y + y; }; return f(x); }
};
kernel void k(device uint *o [[buffer(0)]]) {
	S s = { 3 };
	Box<uint> a;
	Box<float> b;
	o[0] = s.plus(2u);
	o[1] = uint(s.plus(1.5f));
	o[2] = a.run(4u);
	o[3] = uint(b.run(2.5f));
}
