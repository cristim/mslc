// EXPECT: error brace initialization of B with declared constructors is not lowered yet
// B() is not the zero value when a member has a constructor to run: Apple gives 5 for b.a.x.
#include <metal_stdlib>
using namespace metal;
struct A { float x; A() { x = 5; } };
struct B { A a; B() = default; explicit B(float v) { a.x = v; } };
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	B b = B();
	o[i] = b.a.x;
}
