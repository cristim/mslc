// EXPECT: valid
// DISASM-CAPTURE: OpFunctionCall %void %[0-9]+ %([0-9]+) %uint_5(_[0-9]+)?
// DISASM-MATCH-CAPTURED: OpLoad %_struct_[0-9]+ %$1[^%0-9]+OpStore %[0-9]+ %[0-9]+
// DISASM-MATCH: OpFunctionCall %_struct_[0-9]+ %[0-9]+ %[0-9]+ %uint_3
// Refs cristim/mslc#548: the object is an element or a member of a struct; the call comes from another member
// function (bare and through this); a static member template and one that returns a reference stand beside them.
// Values are compared by tests/diffcheck/kernel/class_template_gaps.metal.
#include <metal_stdlib>
using namespace metal;
struct C {
	uint v;
	template <typename T> void add(T x) { v += uint(x); }
	template <typename T> uint next(T x) { add(x); this->add<uint>(1u); return v; }
	template <typename T> static uint twice(T x) { return uint(x) * 2u; }
	template <typename T> thread C &chain(T x) thread { v *= uint(x); return *this; }
	uint bump() { add(2u); return v; }
};
struct H { C inner; };
kernel void k(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	C a[2] = { { 2 }, { 3 } };
	H h = { { i } };
	a[1].add(i);
	h.inner.add(5u);
	o[0] = a[1].next(i) + h.inner.bump() + C::twice(i) + h.inner.chain(3u).v + a[1].v + h.inner.v;
}
