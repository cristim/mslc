// EXPECT: error an array of B, which has a constructor, needs a value for every element
// B() = default still has to run the constructor of the member a, which is not lowered for array elements.
#include <metal_stdlib>
using namespace metal;
struct A { float x; A() { x = 5; } };
struct B { A a; B() = default; explicit B(float v) { a.x = v; } };
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	B b[2];
	o[i] = b[0].a.x;
}
