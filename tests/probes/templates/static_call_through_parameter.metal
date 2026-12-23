// EXPECT: valid
// Refs #555 (C++17 [temp.dep]; values from clang++ -std=c++17). "T::f(a)" calls the static member function of the
// type T is bound to: a struct declared above or below the template, one of two structs of a name in two namespaces,
// an instance of a class template, through a typedef or using of T, and from one template that passes T to another.
// Only the template calls them, and the struct that is not bound is not emitted.
// DISASM: OpConstant %int 101
// DISASM: OpConstant %int 103
// DISASM: OpConstant %int 104
// DISASM: OpConstant %int 105
// DISASM: OpConstant %int 106
// DISASM-NOT: OpConstant %int 102
#include <metal_stdlib>
using namespace metal;
struct Above { static int apply(int a) { return a + 101; } };
namespace A { struct Op { static int apply(int a) { return a + 102; } }; }
template <typename T> int call(int a) { return T::apply(a); }
template <typename T> int viaTypedef(int a) { typedef T U; return U::apply(a); }
template <typename T> int viaUsing(int a) { using U = T; return U::apply(a); }
template <typename T> int nested(int a) { return call<T>(a); }
struct Below {
	static constexpr constant int k = 103;
	static int one(int a) { return a + Below::k; }
	static int apply(int a) { return one(a); }
};
namespace B { struct Op { static int apply(int a) { return a + 104; } }; }
template <typename T> struct Instance { static int apply(int a) { return a + 105; } };
struct Deep { static int apply(int a) { return a + 106; } };
kernel void m(device int* o [[buffer(0)]]) {
	o[0] = call<Above>(o[1]) + viaTypedef<Below>(o[2]) + viaUsing<B::Op>(o[3]) + call<Instance<float> >(o[4])
		+ nested<Deep>(o[5]);
}
