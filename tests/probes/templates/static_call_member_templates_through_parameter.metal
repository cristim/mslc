// EXPECT: valid
// Refs #555 (values from clang++ -std=c++17). Through "T::" a call takes a static member template, with explicit
// (after "template") or deduced arguments, and a default argument, as "S::f" does, for a struct declared below the
// template.
// DISASM: OpConstant %int 111
// DISASM: OpConstant %int 113
// DISASM: OpConstant %int 114
// DISASM: OpConstant %int 115
#include <metal_stdlib>
using namespace metal;
template <typename T> int plain(int a) { return T::f(a); }
template <typename T> int defaulted(int a) { return T::d(a); }
template <typename T> int given(int a) { return T::template g<114>(a); }
template <typename T> int deduced(int a) { return T::h(a); }
struct S {
	static int f(int a) { return a + 111; }
	static int d(int a, int b = 113) { return a + b; }
	template <int N> static int g(int a) { return a + N; }
	template <typename U> static U h(U a) { return a + U(115); }
};
kernel void m(device int* o [[buffer(0)]]) {
	o[0] = plain<S>(o[1]) + defaulted<S>(o[2]) + given<S>(o[3]) + deduced<S>(o[4]);
}
