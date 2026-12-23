// EXPECT: valid
// Refs #555 (values from clang++ -std=c++17). "T::e" names an enumerator of the type T is bound to, as a value, an
// array length, a template argument, a case label and in static_assert, for a struct above or below the template, in
// a namespace, or an instance of a class template, also through a using of T.
// DISASM-MATCH: OpTypeArray %float %uint_7(_[0-9]+)?
// DISASM-MATCH: OpSwitch %[0-9]+ %[0-9]+ 7
// DISASM: OpConstant %int 141
// DISASM: OpConstant %int 142
// DISASM: OpConstant %int 143
// DISASM: OpConstant %int 144
// DISASM-NOT: OpConstant %int 145
#include <metal_stdlib>
using namespace metal;
template <int N> int number() { return N; }
struct Above { enum { e = 141 }; };
namespace A { struct Op { enum { e = 145 }; }; }
template <typename T> int value() { return T::e; }
template <typename T> int aliased() { using U = T; return U::e; }
template <typename T> int uses(int s) {
	static_assert(T::n == 7, "n");
	float a[T::n];
	a[s] = 1.0f;
	switch (s) {
	case T::n: return number<T::e>() + int(a[s]);
	}
	return T::n;
}
struct Below { enum Kind { n = 7, e = 142 }; };
namespace B { struct Op { enum { e = 143 }; }; }
template <typename T> struct Box { enum { e = 144 }; };
kernel void m(device int* o [[buffer(0)]]) {
	o[0] = value<Above>() + uses<Below>(o[1]) + aliased<B::Op>() + value<Box<float> >();
}
