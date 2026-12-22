// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %float %[0-9]+ %[0-9]+ %int_2
// DISASM-MATCH: OpFunctionCall %void %[0-9]+ %[0-9]+ %int_3
// Refs cristim/mslc#548: a member function and a member template of one name are one overload set ([over.match]):
// the function wins an exact argument (the static_assert fails if the template is instantiated with a float), the
// template a deduced one, and on an object that is not const the one that is not const wins. Values are compared
// by tests/diffcheck/kernel/class_template_gaps.metal.
#include <metal_stdlib>
using namespace metal;
struct S {
	float a;
	float f(float x) const { return a + x; }
	template <typename U> float f(U x) const { static_assert(is_same<U, int>::value, "template for a float"); return a - float(x); }
	void set(float x) { a = x; }
	template <typename U> void set(U x) { static_assert(is_same<U, int>::value, "template for a float"); }
};
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ S s{1.5f}; s.set(2.5f); s.set(3); out[i] = s.f(2.0f) + s.f(2) + s.a; }
