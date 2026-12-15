// EXPECT: error brace initialization of S with declared constructors is not lowered yet
// A const member with no initialiser deletes the defaulted default constructor (Apple: call to
// implicitly-deleted default constructor of 'S'), so S() is not the zero value.
#include <metal_stdlib>
using namespace metal;
struct S { const float x; S() = default; explicit S(float v) : x(v) {} };
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	S s = S();
	o[i] = s.x;
}
