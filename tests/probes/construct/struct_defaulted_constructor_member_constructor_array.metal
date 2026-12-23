// EXPECT: valid
// DISASM: OpFunctionCall
// B() = default still runs the constructor of the member a, for every element: clang++ gives 5.
#include <metal_stdlib>
using namespace metal;
struct A { float x; A() { x = 5; } };
struct B { A a; B() = default; explicit B(float v) { a.x = v; } };
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	B b[2];
	o[i] = b[0].a.x;
}
