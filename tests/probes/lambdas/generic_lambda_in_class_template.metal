// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %uint
// DISASM-MATCH: OpFunctionCall %float
//
// A generic lambda in a member of a class template, its body typed by the class's parameter; a class template
// instance that only its body names; and a body local spelled like a field. clang++: a.run(4u) is 16,
// uint(b.run(2.75f)) is 11.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Pair { T v; T twice() const { return v + v; } };
template <typename T> struct Box {
	T a;
	T run(T x) const {
		auto f = [](auto y) { Pair<decltype(y)> p = { y }; auto a = p.twice(); return a; };
		return f(x) + T(f(x));
	}
};
kernel void k(device uint *o [[buffer(0)]]) {
	Box<uint> a = { 1 };
	Box<float> b = { 1.0f };
	o[0] = a.run(4u);
	o[1] = uint(b.run(2.75f));
}
