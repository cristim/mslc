// EXPECT: valid
// Scalar, bool, enum, vector, array and struct static members, each lowered as the file-scope constant it is.
// DISASM-MATCH: OpConstant %float 2\.5
// DISASM-MATCH: OpStore %[0-9]+ %int_71(_[0-9]+)? Aligned
// DISASM-MATCH: OpConstantComposite %v3int %int_41(_[0-9]+)? %int_43(_[0-9]+)? %int_47(_[0-9]+)?
// DISASM-MATCH: OpConstantComposite %_arr_int_uint_3[_0-9]* %int_51(_[0-9]+)? %int_53(_[0-9]+)? %int_57(_[0-9]+)?
// DISASM-MATCH: OpConstant %float 61
// DISASM-MATCH: OpConstant %int 67
#include <metal_stdlib>
using namespace metal;
struct P { float x; int y; };
struct S {
	enum E { first = 71 };
	static constexpr constant float f = 2.5f;
	static constexpr constant bool b = true;
	static constexpr constant E e = first;
	static constexpr constant int3 v = int3(41, 43, 47);
	static constexpr constant int a[] = { 51, 53, 57 };
	static constexpr constant P p = { 61.0f, 67 };
};
kernel void m(device int* o [[buffer(0)]], device float* out [[buffer(1)]], uint i [[thread_position_in_grid]]) {
	out[0] = S::f + S::p.x;
	o[0] = S::e;
	o[1] = S::v.y;
	o[2] = S::a[i];
	o[3] = S::p.y;
	o[4] = S::b ? 1 : 0;
}
