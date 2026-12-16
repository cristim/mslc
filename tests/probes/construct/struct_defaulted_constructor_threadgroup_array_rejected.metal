// EXPECT: error an array of S, which has a constructor, needs a value for every element
// Apple: no matching constructor for initialization of 'threadgroup S[4]'. A constructor is thread-qualified.
#include <metal_stdlib>
using namespace metal;
struct S { float x; S() = default; explicit S(float v) { x = v; } };
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	threadgroup S shared[4];
	o[i] = shared[0].x;
}
