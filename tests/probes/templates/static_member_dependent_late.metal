// EXPECT: valid
// "T::k" depends on T, so it is looked up in the bound type as of the instantiation: a struct declared after the
// function template, and a class template instance the call is the first to name. In expressions, array lengths,
// template arguments, static_assert and case labels.
// DISASM-MATCH: OpTypeArray %float %uint_7(_[0-9]+)?
// DISASM-MATCH: OpSwitch %[0-9]+ %[0-9]+ 7
// DISASM-MATCH: OpReturnValue %int_7(_[0-9]+)?
// DISASM-MATCH: OpReturnValue %int_3(_[0-9]+)?
// DISASM-MATCH: OpReturnValue %int_13(_[0-9]+)?
// DISASM-MATCH: OpReturnValue %int_17(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct Op { static constexpr constant int size = N + 1; };
template <int N> int number() { return N; }
template <typename O> int size() { return O::size; }
template <typename T> int uses(int s) {
	static_assert(T::k == 7, "k");
	float a[T::k];
	a[s] = 1.0f;
	switch (s) {
	case T::k: return number<T::k>() + int(a[s]);
	}
	return T::table[s] + number<T::k>();
}
template <typename T> int late() { return T::k; }
template <typename T> int object() { T t; return t.k; }
template <typename T> int memberType() { typename T::type v = 13; return v; }
struct After { static constexpr constant int k = 7; static constexpr constant int table[2] = { 17, 19 }; int x; typedef int type; };
struct Thirteen { static constexpr constant int k = 13; int x; };
kernel void m(device int* o [[buffer(0)]]) {
	o[0] = uses<After>(o[1]) + late<After>() + size<Op<float, 2> >() + object<Thirteen>() + memberType<After>();
	o[2] = size<Op<float, 16> >();
}
