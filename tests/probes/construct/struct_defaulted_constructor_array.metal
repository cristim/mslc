// EXPECT: valid
// DISASM-MATCH: OpTypeArray %_struct_[0-9]+ %uint_3
// A default constructor that is "= default" runs nothing, so an array of the struct is plain storage, as an
// array of a struct without constructors is. Apple accepts it.
#include <metal_stdlib>
using namespace metal;
struct S { float x; S() = default; explicit S(float v) { x = v; } };
kernel void k(device float* a [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	S s[3];
	s[1] = S(3.0f);
	s[2] = S(a[i]);
	a[i] = s[1].x + s[2].x;
}
